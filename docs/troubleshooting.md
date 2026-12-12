# Troubleshooting and Development Notes

This document records the technical issues encountered during the development, organization, and GitHub publication of the Credit Card Fraud Detection and Transaction Analytics project.

It also documents the solutions, commands, and verification steps used throughout the development process.

---

## 1. GitHub Large File Restrictions

**Issue:**

The project contained two large files:

- Transaction dataset: approximately 337.74 MB.
- Power BI dashboard: approximately 113.6 MB.

GitHub's regular Git file uploads have a 100 MB per-file limit. Therefore, the Power BI dashboard could not be uploaded using ordinary Git tracking.

**Resolution:**

- Added the raw CSV dataset to `.gitignore`.
- Installed and initialized Git Large File Storage (Git LFS).
- Configured Git LFS to track Power BI dashboard files.

```bash
git lfs install
git lfs track "*.pbix"
```

The generated `.gitattributes` file was added to Git.

**Verification:**

```bash
git lfs ls-files
```

This confirmed that the Power BI dashboard was tracked using Git LFS.

---

## 2. Excluding Unnecessary Files Using .gitignore

**Issue:**

The local project contained files that were not appropriate for uploading to GitHub, including:

- Python virtual environments.
- Raw transaction dataset.
- Python cache files.
- Jupyter Notebook checkpoints.
- Installation logs.
- Temporary log files.
- An older notebook that was no longer required.

**Resolution:**

Updated `.gitignore` with the following configuration:

```gitignore
# Python virtual environments
venv/
.venv/

# Dataset
data/*.csv

# Python cache
__pycache__/
*.py[cod]

# Jupyter checkpoints
.ipynb_checkpoints/

# Installation logs
install_log.txt
InstallationLog.txt

# Temporary files
*.log

# Older notebook
notebooks/analysis.ipynb
```

The final notebook was retained:

`notebooks/credit_card_fraud_analysis.ipynb`

The older notebook was excluded from Git tracking while remaining available locally.

**Verification:**

```bash
git check-ignore -v data/credit_card_transactions.csv
git check-ignore -v notebooks/analysis.ipynb
```

---

## 3. Git LFS Configuration and Verification

**Issue:**

The Power BI dashboard exceeded GitHub's regular Git file-size limit.

**Resolution:**

Initialized Git LFS:

```bash
git lfs install
```

Configured `.pbix` files for LFS tracking:

```bash
git lfs track "*.pbix"
```

Added the tracking configuration:

```bash
git add .gitattributes
```

**Verification:**

```bash
git check-attr filter -- dashboard/Credit_Card_Fraud_Dashboard.pbix
```

Expected output:

```text
dashboard/Credit_Card_Fraud_Dashboard.pbix: filter: lfs
```

The tracked files were also verified using:

```bash
git lfs ls-files
```

---

## 4. Git Pathspec Error While Removing the Old Notebook

**Issue:**

While excluding the older notebook from Git tracking, the following command was used:

```bash
git rm --cached notebooks/analysis.ipynb
```

After the file had already been removed from Git tracking and staged, running the same command again resulted in a pathspec error.

**Explanation:**

Git could not find the specified tracked path because it had already been removed from the Git index.

**Resolution:**

Checked the repository status and confirmed that the notebook had already been removed from tracking.

There was no need to repeat the removal command.

The local notebook remained available, while the `.gitignore` rule prevented it from being added again.

---

## 5. Notebook Save Conflict in VS Code

**Issue:**

While working with the Jupyter notebooks in VS Code, a save-conflict notification appeared for the older `analysis.ipynb` notebook.

This happened while organizing and replacing the notebook with the final analysis version.

**Resolution:**

The older notebook was kept separate from the final notebook.

The final notebook was saved under:

```text
notebooks/credit_card_fraud_analysis.ipynb
```

The older notebook was excluded from Git tracking.

Care was taken not to overwrite the final notebook with an older version.

---

## 6. Git Line Ending Warnings

**Issue:**

During Git staging on Windows, warnings appeared indicating that LF line endings would be replaced by CRLF the next time Git updated certain files.

**Explanation:**

Different operating systems use different line-ending conventions:

- LF is commonly used on Linux and macOS.
- CRLF is commonly used on Windows.

Git may display line-ending conversion warnings when files are staged or updated on Windows.

These warnings do not necessarily indicate file corruption or a failed staging operation.

**Resolution:**

The warnings were reviewed, and the staged changes were inspected before committing.

---

## 7. Git Rename Detection

**Issue:**

During staged-change inspection, Git displayed some deleted and newly added files as renamed files.

For example, Git displayed rename-style entries involving:

- `dashboard/dashboard.twb`
- `docs/project_journal.md`
- `notebooks/analysis.ipynb`
- `docs/troubleshooting.md`

**Explanation:**

Git detects renames by comparing file contents and measuring similarity.

A deleted file and a newly added file may be displayed as a rename if Git considers their contents sufficiently similar.

This does not necessarily mean that the files were manually moved or renamed.

**Resolution:**

Inspected the staged changes using:

```bash
git diff --cached --name-status
git diff --cached --stat
```

The file contents and intended repository structure were checked before committing.

---

## 8. Windows Git Safe Directory Warning

**Issue:**

During earlier development, Git encountered a dubious ownership or safe-directory warning when accessing the project repository.

Git uses directory ownership checks as a security measure to prevent operations in repositories owned by unexpected users.

**Resolution:**

The repository was explicitly added to Git's safe-directory configuration.

The command used was:

```bash
git config --global --add safe.directory "F:/CREDIT CARD TRANSACTION ANALYTICS"
```

This was the earlier project directory path used during development.

**Note:**

If the repository is moved to another directory, the safe-directory path may need to be updated accordingly.

---

## 9. Model Metadata File Verification

**Issue:**

During repository inspection, `model_metadata.pkl` appeared to have a size of approximately 0 MB in the file-size display.

This raised a concern about whether the file was empty.

**Investigation:**

The exact file size was checked rather than relying on the rounded display.

**Resolution:**

The file was verified to have a size of 42 bytes.

Therefore, it was not an empty file.

The model metadata file and the trained Random Forest pipeline were retained in the `models/` directory.

---

## 10. Git Staging and Commit Verification

**Issue:**

During repository preparation, multiple files were modified, added, or excluded.

It was important to ensure that the final notebook, documentation, SQL scripts, dashboard, and model artifacts were included correctly without accidentally uploading the raw dataset or unnecessary files.

**Resolution:**

The following commands were used to inspect the repository before committing.

Check repository status:

```bash
git status
git status --short
```

Inspect staged changes:

```bash
git diff --cached --stat
git diff --cached --name-status
```

Verify ignored files:

```bash
git check-ignore -v data/credit_card_transactions.csv
git check-ignore -v notebooks/analysis.ipynb
```

Verify Git LFS:

```bash
git lfs ls-files
```

Verify tracked notebooks:

```bash
git ls-files notebooks/
```

These checks helped confirm that the intended files were staged and unnecessary files were excluded.

---

## 11. README and Dependency Updates

**Issue:**

The root README and project dependencies were updated after the initial repository commit.

Therefore, these changes were not automatically included in the earlier commit.

**Resolution:**

The README was revised to document:

- Project overview.
- Technology stack.
- Dataset information.
- Repository structure.
- Machine learning results.
- Dashboard pages.
- SQL analysis.
- Installation instructions.
- Future improvements.

The `requirements.txt` file was also updated to include the main Python dependencies:

```text
pandas
numpy
matplotlib
seaborn
scikit-learn
joblib
jupyter
openpyxl
```

The updated files needed to be staged, committed, and pushed separately.

---

## 12. Final Repository Preparation

Before publishing the project, the following checks were performed:

- Verified that the final Jupyter Notebook was included.
- Verified that the older notebook was excluded from Git tracking.
- Confirmed that the raw CSV dataset was ignored.
- Confirmed that the Power BI dashboard was tracked through Git LFS.
- Verified that the trained Random Forest pipeline was included.
- Verified that model metadata was included.
- Checked that SQL scripts were included.
- Checked that documentation files were present.
- Reviewed the README and dependency configuration.
- Inspected staged changes before committing.
- Confirmed that Git LFS configuration was included.

The initial project commit was successfully pushed to the existing GitHub repository.

Repository:

https://github.com/Gladiator-0007/credit-card-transaction-analytics

---

## 13. Important Development Notes

### Dataset Management

The raw transaction dataset is excluded from GitHub because of its large file size.

The `data/README.md` file provides information about the dataset directory.

### Model Artifacts

The trained Random Forest pipeline and model metadata are maintained in the `models/` directory.

### Power BI Dashboard

The Power BI dashboard is stored in the `dashboard/` directory and managed using Git LFS.

### Notebook Management

The final analysis notebook is maintained in the `notebooks/` directory.

The older notebook is excluded from Git tracking to avoid unnecessary duplication.

### Dependency Management

Project dependencies are maintained in `requirements.txt`.

They can be installed using:

```bash
pip install -r requirements.txt
```

### Version Control

Git is used for source-code version control, while Git LFS is used to manage the large Power BI dashboard file.

---

## 14. Conclusion

The development process involved more than implementing the fraud detection workflow.

It also required handling dataset size restrictions, managing notebooks, configuring Git LFS, resolving Git and VS Code issues, organizing project documentation, and preparing the repository for publication.

This document records the major technical challenges encountered and the solutions used during the development and publishing process.