# Development Workflow

The project is developed mobile-first from an Android phone. No laptop or desktop is assumed.

## Responsibilities

| Tool or role | Responsibility |
| --- | --- |
| Owner | Approves batches and architectural decisions; reviews the pushed repository |
| ChatGPT | Architecture, specifications, independent review |
| Claude | Implementation in small batches; honest reporting; never approves its own work |
| SPCK Editor | Manually creating/editing files; Git commits and pushes |
| GitHub | Source control; source of truth; permanent documentation |
| Termux | Testing, builds, debugging, command-line operations; may also write files and commit |
| Cloudflare | Git-connected deployment, Pages, Workers, D1 |
| Cloudinary | Shared media infrastructure |

## Typical cycle

1. ChatGPT produces a specification for a batch.
2. The owner gives the specification to Claude.
3. Claude inspects the repository if it can, implements only that batch, and returns complete files.
4. The owner creates or edits the files in SPCK or Termux.
5. The owner tests in Termux when the batch contains code.
6. The owner may ask ChatGPT for an independent review.
7. The owner commits and pushes.
8. The owner approves the batch; status is recorded in `PHASE_STATUS.md`.

## File transfer

- Claude gives each file with its exact relative path and complete contents, never partial snippets.
- The owner can paste files into SPCK, or write them from Termux with a block such as `cat > path << 'EOF'` followed by the contents and a closing `EOF`.
- Existing files must be inspected before being overwritten.

## Sessions without repository access

Some Claude sessions cannot reach GitHub or run commands. In that case Claude says so, provides complete files for manual transfer, and does not claim anything was verified. The owner runs the commands and shares the real output.

## ZIP delivery

When a batch contains many files, Claude may provide a ZIP with the exact files and directory structure. The owner extracts it into the repository and reviews changes before committing.

## Termux working copy

Keep the Termux copy of the repository in Termux's own home folder (for example `~/jenga-digital`). npm workspaces need symlinks, which shared phone storage does not support.

## Git expectations

- Make one or more commits per batch, each with a clear message that names the batch, for example: `Batch 01.5: repository governance completion`.
- Push to GitHub after committing. Unpushed work is not considered saved.
- Check `git status` and the diff before committing.
- Do not commit secrets or credentials, and do not commit `node_modules`.
- Commit `package-lock.json`.
