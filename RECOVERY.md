# Job-Recommendation-System recovery

The recruitment service combines structured extraction, SQLite FTS, NetworkX skills, FAISS vectors and reciprocal rank fusion. FastAPI serves the Next.js client.

## Source record for 2026-12-23

[Job-Recommendation-System](https://github.com/Rohitk69992/Job-Recommendation-System) on `main` at `b542b69b8e7a6eb4c210554c285bb896b2f1a064` is the inspected source before this guide. Source date 2026-12-17T13:42:02+05:30. A commit identifies source, not a last known passing build.

Branch tips at inspection

- `docs/improve-readme` at `6ade73cc1c99ac2f3e7305f7dc24665372298983`
- `main` at `b542b69b8e7a6eb4c210554c285bb896b2f1a064`

Observed checkout pins. To continue one of these snapshots, substitute its hash for the source below. Keep each working directory separate.

- `docs/improve-readme` at `6ade73cc1c99ac2f3e7305f7dc24665372298983`

A local checkout was inspected. Git cannot reconstruct private settings, ignored state or unsaved changes. Preserve the index, working files, local refs and any stashes in an encrypted snapshot before changing branch.

## Fresh Windows checkout

Install Git for Windows and PowerShell. Authenticate with an authorized account using Git Credential Manager. Install Python with the Windows launcher. Use 3.11 as a reconstruction baseline unless the project manifest specifies otherwise. Install Node.js and npm. Follow the package engine constraints and lockfile. Start in a new parent directory. Review storage and network requirements before fetching a full clone. Stop after any failed command.

```powershell
$source = "b542b69b8e7a6eb4c210554c285bb896b2f1a064"
git clone --branch main https://github.com/Rohitk69992/Job-Recommendation-System.git Job-Recommendation-System
if ($LASTEXITCODE) { throw "Clone failed" }
Set-Location Job-Recommendation-System
git switch -c recovery-$($source.Substring(0,8)) $source
if ($LASTEXITCODE -or (git rev-parse HEAD) -ne $source) { throw "Source check failed" }
git status --short
```

## Dependencies and private inputs

GitHub language inventory includes Python, JavaScript, CSS, Batchfile, Shell. Inspect `frontend/package-lock.json`, `frontend/package.json`, `requirements.txt` for versions and build requirements. Do not commit recovered settings or data. Use a separate encrypted store for irreplaceable inputs. No external backup ID or validated restore was established.

`frontend/package.json` declares `next ^15.5.29`, `react ^19.2.3`, `react-dom ^19.2.3`.

Selected version constraints include `fastapi>=0.110.0`, `uvicorn[standard]>=0.29.0`, `pydantic>=2.6.0`, `numpy>=1.26.0`, `pandas>=2.2.0`.

The inspected development checkout was docs/improve-readme. The local recommendation-evaluation branch tip matched the audited main source. Preserve branch names separately. Save artifacts/recruitment_3db.sqlite with consistent companion indexes, embedding model revisions, staged data and private inputs. Inspect src/config.py and src/storage_3db.py. Set NEXT_PUBLIC_API_URL to the loopback API. If the original corpus cannot be restored, scripts/ingest_kaggle_linkedin.py references Kaggle asaniczka/1-3m-linkedin-jobs-and-skills-2024. After license and download approval, python scripts/ingest_kaggle_linkedin.py --limit 5000 builds a reduced sample in a blank workspace. It cannot recover private resumes.

## Rebuild the environment

Work in a new checkout. Review package scripts before installation. Use the same PowerShell session for the checks below.

```powershell
py -3.11 -m venv .recovery-venv
. .\.recovery-venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
```

In a second terminal at the repository root, prepare the client. Start it after the API is ready.

```powershell
Set-Location frontend
npm ci
npm run dev
```

## Checks and startup

Run schema changes and tests only after confirming a disposable target and a verified restore point. Run checks first.

```powershell
$env:PYTHONPATH = "."
python tests/test_end_to_end.py
```

Continue with the following commands after resolving the prerequisites above.

```powershell
python -m uvicorn api.main:app --host 127.0.0.1 --port 8000
```

## Next development task

Check GET /health and /stats, then POST a synthetic resume through /recommend/text. Reconcile returned IDs with the restored database before comparing src/scoring.py results.

## Verification and troubleshooting

PARTIALLY VERIFIED. The default branch, source object, tracked paths and available implementation were inspected. Runtime behavior and the last fully working state are unverified. All other installation, service, data recovery and test steps are DOCUMENTED BUT NOT EXECUTED. If a file is missing, compare git ls-tree -r --name-only HEAD with the expected path and check the private manifest. On version conflicts, compare the active runtime and dependency pins before changing any lockfile. Preserve the failing copy and diagnostic output privately.
