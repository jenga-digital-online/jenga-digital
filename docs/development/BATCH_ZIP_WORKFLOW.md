# Batch ZIP Workflow

This document describes how an authorized development batch is delivered as a ZIP file and installed into the local repository with one short Termux command. It exists so the owner does not have to paste large blocks of commands into Termux for ordinary batch updates.

It is a delivery mechanism only. It does not change any architecture, phase or batch governance rule. The rules in `docs/PHASE_MANAGEMENT.md`, `docs/DEVELOPMENT_WORKFLOW.md` and `DECISIONS.md` still apply.

## 1. Roles

| Who | Does what |
| --- | --- |
| Claude | Implements an authorized batch, packages every new and changed file into a ZIP, and gives the ZIP to the owner. Never commits or pushes. |
| Owner | Downloads the ZIP to the phone, runs the installer in Termux, reviews the diff, then stages, commits and pushes manually. |
| Installer script | Validates the repository and the ZIP, installs the files, shows the diff. Never stages, commits or pushes. |
| ChatGPT | Independently reviews the resulting GitHub commit. |
| GitHub | Remains the source of truth. |

## 2. Files

| File | Purpose |
| --- | --- |
| `scripts/install-batch-zip.sh` | Runs in Termux. Installs a batch ZIP safely. |
| `scripts/build-batch-zip.sh` | Runs where the batch was written (Claude's environment or any shell). Builds a ZIP in the standard format. |
| `docs/development/BATCH_ZIP_WORKFLOW.md` | This document. |

## 3. One-time setup in Termux

1. Install the required packages: `pkg install git unzip`
2. Give Termux access to your Downloads folder: `termux-setup-storage` (allow access when asked). This creates `~/storage/downloads`.
3. Make sure your repository is clean and up to date: `cd ~/jenga-digital`, then `git pull`, then `git status --short` (it must print nothing).
4. Install the tooling from its ZIP (see the first tooling ZIP delivery for the exact command).
5. Optional shortcut: `echo "alias jbatch='bash ~/jenga-digital/scripts/install-batch-zip.sh --latest'" >> ~/.bashrc`, then restart Termux.

## 4. Everyday use

1. Claude delivers a ZIP named like `JENGA_BATCH_02_1.zip`.
2. Save it to your phone's Downloads folder.
3. In Termux run one of:

   - `bash ~/jenga-digital/scripts/install-batch-zip.sh --latest`
   - `bash ~/jenga-digital/scripts/install-batch-zip.sh ~/storage/downloads/JENGA_BATCH_02_1.zip`
   - `jbatch` (if you set up the alias)

4. Read the summary and the diff. To check a ZIP without changing anything, add `--dry-run`.
5. If you are satisfied, run the commands the installer prints, one at a time: `git add` (only the listed files), `git diff --cached --stat`, `git commit`, `git push`.
6. To discard an installed batch, use the discard commands the installer prints.

## 5. The batch ZIP format

The ZIP holds the changed and new repository files at their exact repository paths, plus one file at the top level named `BATCH_MANIFEST.md`.

Example layout of `JENGA_BATCH_02_1.zip`:

    BATCH_MANIFEST.md
    HANDOFF.md
    PHASE_STATUS.md
    docs/architecture/CORE_CONCEPTS.md

`BATCH_MANIFEST.md` has these sections (level 2 headings), in this order of meaning:

1. Files included (generated table of actions and checksums)
2. Objective
3. Changes made
4. Dependencies
5. Tests performed and results
6. Limitations
7. Confirmation (no unauthorized files or changes are included)

It ends with a machine-readable block that the installer checks against the archive:

    ```jenga-manifest
    batch: 02.1
    title: Platform Vision and Domain Terminology
    branch: main
    base: 0ebf042
    commit-message: docs: establish Phase 02 platform vision and terminology
    file: MODIFY docs/architecture/CORE_CONCEPTS.md <64-character sha256>
    file: ADD docs/architecture/NEW_FILE.md <64-character sha256>
    ```

Rules:

- `ADD` means the file must not exist yet. `MODIFY` means the file must already be tracked by Git.
- A batch ZIP cannot delete or rename files. Deletions and moves are done by the owner, deliberately.
- `base` is the commit the batch was built on, or `none`. The installer refuses to run if your repository does not include that commit.
- Paths may use letters, digits and the characters `. _ @ + - /` only.

## 6. What the installer checks

Repository checks, before the ZIP is opened:

- It is run inside a Git repository whose `origin` is `github.com/jenga-digital-online/jenga-digital`.
- A branch is checked out (not detached) and no merge, rebase or cherry-pick is in progress.
- The working tree is completely clean, including untracked files. If it is not, the installer stops and lists the changes. It never overwrites uncommitted work.

ZIP checks, before anything is extracted:

- The ZIP passes its integrity test and is not larger than the limits (300 entries, 20 MB in total, 5 MB per file).
- No absolute paths, no `..` or `.` components, no backslashes, no unusual characters, no duplicate entries.
- No symbolic links or special files, no paths inside `.git` or `node_modules`, no environment files.

Manifest checks:

- `BATCH_MANIFEST.md` exists with every required section and exactly one machine-readable block.
- The ZIP contains exactly the files the manifest lists, no more and no fewer, and every SHA-256 checksum matches.
- The current branch equals the manifest branch, and `base` is in your history.
- `ADD` targets do not exist, `MODIFY` targets are tracked, and no destination passes through a symbolic link.
- A batch that modifies `scripts/install-batch-zip.sh` itself is refused unless you pass `--allow-installer-update`.

After installing, it checks that Git reports changes only to the manifest files, runs `git diff --check` (including new files), and rolls everything back automatically if any check fails.

## 7. What it never does

- It never runs `git add`, `git commit` or `git push`.
- It never deletes files or overwrites files that are not tracked MODIFY targets.
- It never changes application code, dependencies or configuration unless the batch itself, as authorized and listed in its manifest, includes those files.
- It never marks a batch approved. Status and handoff documents change only when a batch ZIP includes them, and approval is recorded only after an explicit owner decision.

## 8. Building a batch ZIP

On the side that wrote the batch:

1. Put the new and changed files under a stage folder at their repository paths.
2. Write a `changes.txt` with one line per file: `ADD path` or `MODIFY path`.
3. Write a `manifest-body.md` containing the sections Objective, Changes made, Dependencies, Tests performed and results, Limitations and Confirmation.
4. Run `scripts/build-batch-zip.sh` (run it with `--help` for the options).
5. Test with `--dry-run` where a repository is available.

## 9. Limitations

- Claude cannot reach your phone, your Termux or your GitHub credentials. The ZIP reaches you through the Claude app or website, and you move it into Termux through your Downloads folder.
- The location where the Claude app saves a downloaded file depends on your phone and the app. If `--latest` cannot find it, pass the full path instead. `ls ~/storage/downloads | grep JENGA` helps.
- The installer was tested on Linux against a temporary repository. It has not been tested on your phone until you run it there.
- The installer rejects unusual file names on purpose. Spaces and non-ASCII characters in repository paths are not supported by this workflow.

## 10. Troubleshooting

| Message | What to do |
| --- | --- |
| Working tree has uncommitted changes | Commit or discard your changes, then run it again. |
| Repository does not include commit ... | Run `git pull`, then run it again. |
| ZIP contents do not match its manifest | The ZIP was altered or built wrongly. Ask for a new one. |
| Checksum mismatch | The download was damaged. Download it again. |
| No JENGA_*.zip found | Run `termux-setup-storage`, or pass the ZIP path explicitly. |
| Required tool missing | Run `pkg install git unzip`. |
