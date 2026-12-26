# Contributing to iso27001-open-toolkit

Thank you for your interest in contributing to `iso27001-open-toolkit`. Contributions from System Administrators, GRC Consultants, Auditors, and Security Engineers are welcome via **Issues** and **Pull Requests**.

---

## Language & Formatting Conventions

To keep the repository consistent and usable both internationally and within the Italian regulatory context:

* **English:** Folder names, file names (`kebab-case`), YAML frontmatter keys, `README.md`, `CHANGELOG.md`, commit messages, and technical guides in `04-technical-bridge/`.
* **Italian:** Policy text (`01-policies/`), operational procedures (`02-procedures/`), register descriptions (`03-registers/`), and the Italian regulatory delta (`05-nis2-italy-overlay/`), strictly aligned with *D.Lgs. 138/2024* and *ACN / CSIRT Italia* terminology.
* **Metadata:** Every new policy or procedure must start from the base templates in `99-templates/` and preserve valid YAML frontmatter (including `iso_27001_2022` and `nis2_relevant` fields).

---

## Security & Sanitization Rules (Strict)

Before opening a Pull Request or Issue, ensure your submission contains **zero real-world sensitive data**:

* Do **not** include real company names, client details, or personal contact information.
* Do **not** commit real public IP addresses, internal domains, API keys, tokens, or credentials. Use RFC 5737 documentation IPs (e.g., `192.0.2.0/24`, `198.51.100.0/24`) and `.example` domains.
* Keep technical examples vendor-neutral or focused on open-source tooling.

---

## How to Contribute

1. **Fork** the repository and create a dedicated branch from `main`:
   ```bash
   git checkout -b feat/short-description
   ```
2. **Make your changes** following the folder structure and naming conventions.
3. **Update cross-references** if you add a new policy, procedure, or technical guide (e.g., update `00-isms-core/soa-iso27001-nis2.csv` and `README.md` if applicable).
4. **Commit** using clear, concise messages (Conventional Commits style preferred):
   * `feat: add Wazuh FIM rule example to technical bridge`
   * `fix: align ACN baseline reference in soa-iso27001-nis2.csv`
   * `docs: clarify restore test frequency in proc-02`
5. **Open a Pull Request** describing *what* changed and *why* (including any relevant ISO 27001 clause or NIS2 article).

---

## Licensing Agreement

By submitting a contribution to this repository, you agree that your work will be licensed under the repository's dual-licensing model:
* **CC BY-SA 4.0** for documentation, policies, procedures, and registers.
* **MIT License** for code, scripts, and technical configuration snippets.
