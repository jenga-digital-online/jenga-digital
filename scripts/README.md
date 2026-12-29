# scripts

Automation and maintenance scripts.

| Script | Purpose |
| --- | --- |
| `install-batch-zip.sh` | Runs in Termux. Safely installs a batch ZIP into the local repository and shows the diff. Never stages, commits or pushes. |
| `build-batch-zip.sh` | Packages a batch into the standard ZIP format, for the installer. |

See `docs/development/BATCH_ZIP_WORKFLOW.md` for how the batch ZIP workflow works.

Status: these two scripts are delivery tooling only. They contain no application logic. No other scripts exist yet.
