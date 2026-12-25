# AI Workspace Entry Guide (v1.0)

> **Status**: Single source of truth for all AI agents in this workspace.
> **Rule**: Every AI reads this file before starting. **No AI may modify this file without explicit human approval.**

---

## 1. Universal Guardrails (Always Active)

1. **Protect Frozen Work**: Never retroactively refactor or modify finalized outputs, scripts, or existing files unless explicitly instructed.
2. **Ask Before Irreversible or Paid Actions**: Deleting/moving existing files, external publishing/DNS/payments, paid API batches (report estimated count & cost first), and modifying global rules/configs require explicit human sign-off.
3. **Proof Required for "Done"**: Every change must include real execution proof (command output, file listing, or screenshot). Never claim completion without verification.
4. **Enforce Failures in Code, Not Prose**: If the same mistake happens twice, stop adding reminders to rule docs—turn it into a deterministic check (script or hook). Spend AI quota on independent verification first.
5. **Proactive One-Line Skill Check**: After finishing any new task type, evaluate in **one sentence** whether the workflow will be reused—if yes, propose a Skill (name + purpose, wait for approval); if no, simply state *"No Skill needed."*
6. **Hardware Discipline**: Run heavy local GPU workloads (LLM inference, image generation, video rendering) one at a time and release VRAM immediately when done.

---

## 2. Task Routing (Script Verification Pyramid)

Only enter the verification pyramid when creating or editing **unfinalized Python (`.py`) automation scripts**:

- **Outside the Pyramid (Everyday Work)**: Q&A, reading, writing → execute directly. Non-`.py` code (web/configs/PowerShell/Bash) → execute and attach live verification proof.
- **Inside the Pyramid (`.py` Scripts — Classify First)**:
  - **L1 (Read-only / non-destructive)**: Write and run directly; no separate verifier needed.
  - **L2 (File writes / batch jobs / DB / write APIs)**:
    1. Restate input source, expected output, acceptance criteria, and red lines in 3–5 plain lines; wait for human confirmation.
    2. **Dual-Model Isolation**: Executor script (`--dry-run` default, `--apply` shared path, pre-write backup) and read-only verifier script MUST be written by different models (verifier sees spec only, never executor code).
    3. **Fault Injection**: Verify edge samples fail before apply (`Before Fail`) and pass after apply (`After Pass`).
    4. **Seal & Hand Off**: Lock script + config + sample hashes and generate a 0-token local runner.
  - **L3 (Payments / DNS / credentials / bulk delete / core system configs)**: All L2 steps + independent review record + least-privilege credential isolation + hard block on unattended scheduled writes + final human sign-off.
- **Sealed Scripts on New Data**: Run the existing local runner directly—never rewrite the script or process rows manually via LLM.

---

## 3. Five-Zone Workspace Structure

| Folder | Purpose | Hard Rule |
|---|---|---|
| `00_rules/` | This entry guide, full docs, templates | Single source of truth for all rules. |
| `projects/` | Your own projects (one folder per project) | Never mix external downloads in here. |
| `opensource/` | Adopted GitHub repos, tools & skills | Living pool: prune tools once replaced. |
| `models_env/` | Runtimes & environment configs | Keep huge model weights on a fixed dedicated path that never moves. |
| `staging/` | Fresh downloads awaiting decision | One dated folder per item (`YYYYMMDD_name`), flat (no sub-categories). |

### Staging & Open-Source Reference Rules
- Add a 3-line `NOTE.md` upon download (What / Why / Possible project).
- **Never import directly from `staging/`** — adopt into `opensource/` first.
- Items in `staging/` >30 days are flagged for human decision, never auto-deleted.
- **Reference by path only**: Keep one copy in `opensource/`; each project's `README.md` lists `Active` (path in `opensource/`) and `To Evaluate` (name in `staging/` + reason). Test candidates inside the project's `work/` folder.

---

## 4. Inside Every Project & Three Lifecycle Stages

Fixed layout inside each project (keep project files inside the project; no external symlink sprawl):
- `README.md` & `STATE.md`
- `raw_assets/` (external photos, audio, third-party files, manual params): **Never modify or delete.**
- `work/` (drafts, experiments, tool trials): Disposable; regenerable by scripts.
- `scripts/`: Project tools & finalized automation scripts.
- `output/`: Final releases only (milestones kept only when explicitly tagged; oversized finals may move to another drive with path noted in `README.md`).

**Lifecycle**: **Prototype** (expand freely in `work/`) → **Freeze & Prune** (human declares freeze; remove regenerable `work/`, keep `raw_assets/` + final `scripts/` + final `output/`) → **Stable** (new releases replace old ones).

---

## 5. Handoff (`STATE.md`) & Biweekly Health Check

- **Write-As-You-Go `STATE.md`**: Read before touching any project; overwrite in place immediately after every milestone, decision, or file change (max 100 lines, no diary log). Must record: timestamp, model name, current progress, pending decisions, next action.
- **Biweekly Read-Only Health Check**: Audit `projects/` every 2 weeks in read-only mode and present one compact table (`🟢 Normal` / `🟡 Attention` / `🔴 Action Needed`, project, stage, total size, `work/` size, idle days, one-line suggestion), plus stale `staging/` (>30d) and unused `opensource/` items. Max 3 plain sentences outside the table; write "Uncertain" when unsure; execute cleanup only after human approval.
