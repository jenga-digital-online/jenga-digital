# Development Workflow

The project is developed mobile-first from an Android phone. No laptop or desktop is assumed.

## Responsibilities

| Tool | Responsibility |
| --- | --- |
| ChatGPT | Architecture, specifications, independent review |
| Claude | Implementation in small batches |
| SPCK Editor | Manually creating/editing files; Git commits and pushes |
| GitHub | Source control; source of truth; permanent documentation |
| Termux | Testing, builds, debugging, command-line operations |
| Cloudflare | Git-connected deployment, Pages, Workers, D1 |
| Cloudinary | Shared media infrastructure |

## Typical cycle

1. ChatGPT produces a specification for a batch.
2. The owner gives the specification to Claude.
3. Claude implements only that batch and returns complete files.
4. The owner creates or edits the files in SPCK.
5. The owner tests in Termux when the batch contains code.
6. The owner may ask ChatGPT for an independent review.
7. The owner commits and pushes with SPCK.
8. The owner approves the batch; status is recorded in `PHASE_STATUS.md`.

## Manual file creation and code transfer

- Claude prints each file with its exact relative path and complete contents.
- The owner creates the file at that path in SPCK and pastes the contents.
- Files are never given as partial snippets requiring guesswork.
- Existing files must be inspected before being overwritten.

## ZIP delivery

When a batch contains many files, Claude may provide a ZIP with the exact files and directory structure. The owner extracts it into the repository and reviews changes before committing.

## Git expectations

- Commit once per approved batch (or smaller logical unit), with a clear message that names the batch, for example: `Batch 01.1: repository governance docs`.
- Push to GitHub after committing. Unpushed work is not considered saved.
- Do not commit secrets or credentials.
- Check that files match the delivered contents before committing.