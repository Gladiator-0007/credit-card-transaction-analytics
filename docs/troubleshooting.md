# Troubleshooting and Development Notes

This document records technical issues encountered while developing and organizing the Credit Card Fraud Detection and Transaction Analytics project.

## 1. GitHub Large File Restrictions

**Issue:** The transaction dataset was approximately 337.74 MB, and the Power BI dashboard was approximately 113.6 MB. GitHub's regular Git file uploads have a 100 MB per-file limit.

**Resolution:**
- Added the CSV dataset to `.gitignore`.
- Installed and initialized Git Large File Storage (Git LFS).
- Configured Git LFS to track Power BI dashboard files using:

```bash
git lfs track "*.pbix"
```

- Verified dashboard tracking using:

```bash
git lfs ls-files
```

## 2. Excluding Unnecessary Files

**Issue:** The local Python virtual environment, raw dataset, installation logs, and temporary files should not be uploaded to GitHub.

**Resolution:** Updated `.gitignore` to exclude:

```gitignore
venv/
.venv/
data/*.csv
__pycache__/
*.py[cod]
.ipynb_checkpoints/
install_log.txt
InstallationLog.txt
*.log
```

The final notebook was retained, while the older notebook was excluded from Git tracking.

## 3. Git LFS Configuration

**Issue:** The Power BI dashboard exceeded GitHub's regular file-size limit.

**Resolution:**

Initialized Git LFS:

```bash
git lfs install
```

Configured `.pbix` tracking:

```bash
git lfs track "*.pbix"
```

Added the generated tracking configuration:

```bash
git add .gitattributes
```

Verified that the dashboard uses the LFS filter:

```bash
git check-attr filter -- dashboard/Credit_Card_Fraud_Dashboard.pbix
```

Expected result:

```text
dashboard/Credit_Card_Fraud_Dashboard.pbix: filter: lfs
```

## 4. Git Line Ending Warnings

**Issue:** Git displayed warnings that LF line endings would be replaced by CRLF when it next updated certain files on Windows.

**Explanation:** These warnings relate to differences between Unix-style LF and Windows-style CRLF line endings.

They do not necessarily indicate file corruption or a failed staging operation.

## 5. Git Rename Detection

**Issue:** Git displayed some deleted and newly added files as renamed files.

**Explanation:** Git detects renames by comparing file contents and similarity. It may classify a deletion and a new file as a rename even when the files were not manually moved.

**Resolution:** Inspect the staged changes and file contents before committing to ensure the intended repository structure is preserved.

## 6. Repository Verification Commands

The following commands were used to verify the repository before committing:

```bash
git status
git status --short
git check-ignore -v data/credit_card_transactions.csv
git check-attr filter -- dashboard/Credit_Card_Fraud_Dashboard.pbix
git lfs ls-files
git diff --cached --stat
```

These checks help verify ignored files, staged changes, LFS tracking, and repository contents.

## 7. Final Repository Preparation

Before pushing the project:

- Verify that the final notebook is included.
- Verify that the old notebook is excluded.
- Confirm that the raw CSV dataset is ignored.
- Confirm that the Power BI dashboard is tracked through Git LFS.
- Verify that model artifacts and documentation are included.
- Review staged changes before committing.