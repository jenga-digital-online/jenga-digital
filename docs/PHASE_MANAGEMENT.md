# Phase Management

## Phases and batches

- Work is split into **phases** (the 12 infrastructure phases in `PHASE_STATUS.md`).
- Each phase is split into small **batches**, numbered `PP.B` (for example `01.1`).
- A batch is a small, reviewable unit of work with a written objective.
- A phase must be defined and approved by the owner before any implementation in that phase begins. Undefined phases are placeholders and must not be given titles, objectives or scope by an implementation agent.
- Work on a batch never begins on the next batch without owner approval.

## Acceptance criteria

Every batch specification should list acceptance criteria: concrete, checkable conditions (for example, required files exist and are consistent). A batch is ready for review only when its criteria are met.

## Implemented, tested, approved

These terms are not interchangeable, and "completed" is not a status.

- **Implemented:** the work has been written and delivered. It says nothing about whether it works.
- **Tested:** the work has been run or checked and results recorded (for example in Termux). Documentation-only batches record a consistency review instead.
- **Approved:** the owner has verified and accepted the batch. Only the owner approves.

A batch moves through these in order. Status must never claim more than has actually happened, and approval must not be recorded without evidence (an explicit owner statement). If approval evidence is missing, the batch stays "awaiting owner confirmation".

**Closed** is a phase lifecycle status, not a batch status. A phase is closed only by an explicit owner decision. Closing a phase does not change the implemented, tested or approved records of its batches: a batch the owner has not confirmed stays "awaiting owner confirmation" after its phase is closed.

## Governance rules

- The owner approves batches and decides architecture. Claude and ChatGPT never mark an approval on the owner's behalf.
- Claude implements the batch it is asked to do, reports honestly what was and was not done or tested, and stops after delivery.
- ChatGPT provides architecture, specifications and independent review.
- Every new session must inspect the actual repository before changing anything. The repository, not a handoff or brief, is the source of truth.
- A session without repository access or a shell must say so, provide complete files for manual transfer, and not claim anything was verified.
- No new architectural decision is introduced silently. Decisions are recorded in `DECISIONS.md` only with owner approval.
- No unapproved batch or phase is started.

## Handoff requirements

At the end of each batch, `HANDOFF.md` must contain: project identity, current phase and batch, objective, files created or modified, work completed, work not completed, tests and results, known issues, decisions made, owner decisions still required, exact next steps, and the instruction to inspect the repository before continuing.

## Resuming with a new Claude account

1. The owner gives the new account the batch instructions and the current repository files (at minimum `HANDOFF.md`, `PHASE_STATUS.md`, `DECISIONS.md`).
2. The new account inspects the repository before doing anything.
3. It confirms the current phase and batch from `PHASE_STATUS.md`.
4. It continues only the batch it was asked to do and introduces no silent architectural decisions.
5. It updates `PHASE_STATUS.md` and `HANDOFF.md` when finished, and does not mark owner approval.
