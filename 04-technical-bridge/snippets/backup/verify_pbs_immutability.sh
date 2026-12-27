#!/usr/bin/env bash
# License: MIT
# Target host: Proxmox Backup Server (PBS) — Strictly Read-Only Audit Script
# Purpose: Collect immutable backup & replication audit evidence for ISO/IEC 27001:2022 (A.8.13, A.5.30)
#          and NIS2 / ACN Det. 379907/2025 (PR.DS-11, RC.RP-01) — aligned with TECH-BRIDGE-04 & PROC-02.
# Usage:
#   sudo ./verify_pbs_immutability.sh
#   sudo ./verify_pbs_immutability.sh --export /root/private-audits

set -euo pipefail

EXPORT_DIR=""
if [[ "${1:-}" == "--export" ]]; then
  if [[ -z "${2:-}" ]]; then
    echo "ERROR: --export requires a target directory path." >&2
    exit 1
  fi
  EXPORT_DIR="$2"
fi

if ! command -v proxmox-backup-manager >/dev/null 2>&1; then
  echo "ERROR: 'proxmox-backup-manager' not found. Run this script directly on a Proxmox Backup Server host." >&2
  exit 1
fi

TIMESTAMP="$(date -u '+%Y-%m-%d_%H%M_UTC')"
HOSTNAME_FQDN="$(hostname -f 2>/dev/null || hostname)"

run_audit() {
  echo "================================================================================"
  echo "ISO/IEC 27001:2022 & NIS2 (ACN PR.DS-11 / RC.RP-01) — Proxmox PBS Read-Only Audit"
  echo "Host: ${HOSTNAME_FQDN} | Timestamp: ${TIMESTAMP}"
  echo "================================================================================"
  echo ""

  echo "[1/6] Datastore Inventory & Capacity (A.8.6 / PR.DS-11)"
  echo "--------------------------------------------------------------------------------"
  proxmox-backup-manager datastore list || echo "WARN: Unable to list datastores."
  echo ""
  echo "Filesystem usage (alert threshold >= 85% per TECH-BRIDGE-04):"
  df -hT -x tmpfs -x devtmpfs -x squashfs || true
  echo ""

  echo "[2/6] Users & API Tokens (Append-Only Least Privilege Check — PR.AA-01 / PR.DS-11)"
  echo "--------------------------------------------------------------------------------"
  proxmox-backup-manager user list || echo "WARN: Unable to list PBS users."
  echo ""

  echo "[3/6] ACL Matrix — Verify Backup Tokens Have DatastoreBackup ONLY (No Modify/Prune)"
  echo "--------------------------------------------------------------------------------"
  ACL_OUTPUT="$(proxmox-backup-manager acl list 2>&1 || true)"
  echo "${ACL_OUTPUT}"
  echo ""
  if echo "${ACL_OUTPUT}" | grep -Eiq 'pve-backup.*(Admin|DatastoreAdmin|DatastoreModify|DatastorePowerUser)'; then
    echo "[FAIL] Detected elevated delete/modify permissions on a 'pve-backup' identity! Restrict strictly to DatastoreBackup."
  else
    echo "[OK] No elevated Admin/Modify/PowerUser role detected on 'pve-backup' identities (verify manually against your token naming)."
  fi
  echo ""

  echo "[4/6] Scheduled Verify Jobs (Automated Bit-Rot / SHA-256 Integrity — RC.RP-01)"
  echo "--------------------------------------------------------------------------------"
  proxmox-backup-manager verify-job list || echo "WARN: Unable to list verify jobs."
  echo ""

  echo "[5/6] Scheduled Pull-Sync & Prune Jobs (3-2-1-1-0 Off-Site & Local Prune — PR.DS-11)"
  echo "--------------------------------------------------------------------------------"
  echo "-- Sync Jobs:"
  proxmox-backup-manager sync-job list || echo "WARN: Unable to list sync jobs."
  echo ""
  echo "-- Prune Jobs:"
  proxmox-backup-manager prune-job list || echo "WARN: Unable to list prune jobs."
  echo ""

  echo "[6/6] Recent PBS Tasks — Errors / Warnings Check (Last 30 Tasks)"
  echo "--------------------------------------------------------------------------------"
  TASK_OUTPUT="$(proxmox-backup-manager task list --limit 30 2>&1 || true)"
  echo "${TASK_OUTPUT}"
  echo ""
  echo "================================================================================"
  echo "Audit complete. Archive exported evidence strictly in a PRIVATE internal folder."
  echo "================================================================================"
}

if [[ -n "${EXPORT_DIR}" ]]; then
  mkdir -p "${EXPORT_DIR}"
  OUT_FILE="${EXPORT_DIR}/pbs-immutability-audit-${TIMESTAMP}.txt"
  run_audit | tee "${OUT_FILE}"
  chmod 640 "${OUT_FILE}"
  echo ""
  echo "Audit evidence saved to: ${OUT_FILE}"
  echo "Reminder: NEVER commit real PBS audit outputs to a public repository."
else
  run_audit
fi
