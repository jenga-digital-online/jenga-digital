# Phase Management

## Phases and batches

- Work is split into **phases** (the 12 infrastructure phases in `PHASE_STATUS.md`).
- Each phase is split into small **batches**, numbered `PP.B` (for example `01.1`).
- A batch is a small, reviewable unit of work with a written objective.
- Work on a batch never begins on the next batch without owner approval.

## Acceptance criteria

Every batch specification should list acceptance criteria: concrete, checkable conditions (for example, required files exist and are consistent). A batch is complete only when its criteria are met.

## Implemented, tested, approved

- **Implemented:** the work has been written and delivered. It says nothing about whether it works.
- **Tested:** the work has been run or checked and results recorded (for example in Termux). Documentation-only batches record a consistency check instead.
- **Approved:** the owner has verified and accepted the batch. Only the owner approves.

A batch moves through these in order. Status must never claim more than has actually happened.

## Handoff requirements

At the end of each batch, `HANDOFF.md` must contain: project identity, current phase and batch, objective, files created or modified, work completed, work not completed, tests and results, known issues, decisions made, exact next steps, and the instruction to inspect the repository before continuing.

## Resuming with a new Claude account

1. The owner gives the new account the batch instructions and the current repository files (at minimum `HANDOFF.md`, `PHASE_STATUS.md`, `DECISIONS.md`).
2. The new account inspects the repository before doing anything.
3. It confirms the current phase and batch from `PHASE_STATUS.md`.
4. It continues only the batch it was asked to do and introduces no silent architectural decisions.
5. It updates `PHASE_STATUS.md` and `HANDOFF.md` when finished.