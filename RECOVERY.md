# Job-Recommendation-System — Recovery & Archival Guide

**Archival date:** 2026-12-23
**Repository URL:** https://github.com/Rohitk69992/Job-Recommendation-System
**Default branch:** `main` (source commit `b542b69b8e7a6eb4c210554c285bb896b2f1a064`; docs commit `a120dcce80ee2dd6f370bd58bd1caf2e87e794da`)
**Active development branch:** `docs/improve-readme` (source commit `6ade73cc1c99ac2f3e7305f7dc24665372298983`; docs commit `15000bf0c625ffb226f886d9be4a0988a2c648db`)
**Local branch `feature/recommendation-evaluation`:** matches `main` (`b542b69b8e7a6eb4c210554c285bb896b2f1a064`)
**Recovery script:** [`scripts/recover_job_rec.ps1`](scripts/recover_job_rec.ps1) (PowerShell 5.1 & 7+, non-destructive, idempotent)

> Existing `README.md` is preserved unchanged. Note this repository is a fork of `manireddy11/Job-Recommendation-System`.

## 1. Current State & External Assets Required

- Local checkout working tree is clean (`0` staged / `0` unstaged / `0` untracked).
- **Critical ignored external assets (NOT in Git, ~961.7 MiB total):**
  - `artifacts/recruitment_3db.sqlite` (543.95 MiB, 17 tables)
  - `artifacts/_kaggle_staging.sqlite` (408.24 MiB, 1 table)
  - Companion FAISS/embedding files in `artifacts/` and private/local resume corpus in `data/` (1.78 MiB).
  - Re-ingesting Kaggle `asaniczka/1-3m-linkedin-jobs-and-skills-2024` cannot recreate private resumes or exact index state.

## 2. Fresh Windows Recovery Workflow

```powershell
$TargetDir = Read-Host "Parent directory"
git clone --branch docs/improve-readme https://github.com/Rohitk69992/Job-Recommendation-System.git (Join-Path $TargetDir "Job-Recommendation-System")
Set-Location (Join-Path $TargetDir "Job-Recommendation-System")

.\scripts\recover_job_rec.ps1 -Mode Check -ExternalArtifactsRoot "<RESTORED_ARTIFACTS_ROOT>"
.\scripts\recover_job_rec.ps1 -Mode Bootstrap -ApproveInstall
.\scripts\recover_job_rec.ps1 -Mode Verify -ExternalArtifactsRoot "<RESTORED_ARTIFACTS_ROOT>"
```

## 3. Startup & Next Task

- **API:** `$env:PYTHONPATH = "."; .\.venv\Scripts\python.exe -m uvicorn api.main:app --host 127.0.0.1 --port 8000`
- **Frontend:** `Set-Location frontend; npm run dev` (set `NEXT_PUBLIC_API_URL=http://127.0.0.1:8000`)
- **Tests:** `$env:PYTHONPATH = "."; .\.venv\Scripts\python.exe tests/test_end_to_end.py`
- **Next task:** Verify `/health`, `/stats`, and `/recommend/text` against the restored SQLite/FAISS snapshot, then evaluate `src/scoring.py`.
- **Verification status (2026-12-23):** Source branches & `scripts/recover_job_rec.ps1` pushed and scanned (`gitleaks`: 0 leaks). SQLite/FAISS external backup & live app restart **NOT YET EXECUTED**.
