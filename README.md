# RaWu AI-Playground

[![CI](https://github.com/ugoodraul/rawu-ai-playground/actions/workflows/ci.yml/badge.svg)](.github/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-a8825a.svg)](LICENSE)
[![Zero Dependencies](https://img.shields.io/badge/Dependencies-Zero-4a9e6c.svg)](#)
[![Platforms](https://img.shields.io/badge/Platform-Windows%20%7C%20macOS%20%7C%20Linux-3776AB.svg)](#)

> **One Entry Doc · Five Clean Zones · Zero Cross-Model Amnesia**
> A minimal, local-first folder architecture and multi-AI governance blueprint for anyone running multiple AI agents (Claude Code, Antigravity, Codex, Hermes, local LLMs) on the same machine.

Part of the **RaWu Open-Source Trilogy**:
1. **[RaWu AI-Tango-Pyramid](https://github.com/ugoodraul/rawu-ai-tango-pyramid)** — Dual-model blind verification & SHA-256 sealing for AI-generated Python scripts.
2. **RaWu AI-Playground** *(this repo)* — Local workspace folder structure, cross-model handoff (`STATE.md`), and human-in-the-loop rule governance.
3. **RaWu Essay2Video-NoCloud** *(upcoming)* — Local-first 9-stage automated video production pipeline.

---

## Why RaWu AI-Playground?

When you work with multiple AI coding agents and local models on one computer, four things quickly break down:
1. **Rule sprawl**: Every agent reads a different config file; rules drift and contradict each other.
2. **Folder bloat**: Downloaded GitHub repos, half-baked experiments, huge model weights, and production projects pile into one giant mess.
3. **Cross-model amnesia**: Switching models (or losing a session mid-task) forces you to re-explain project state from scratch.
4. **Over-eager agents**: Autonomous agents rewrite rules, duplicate open-source repos into projects, or delete assets without permission.

**RaWu AI-Playground** solves all four with a plain-language, zero-dependency workspace standard you can initialize in 10 seconds.

---

## The Five-Zone Architecture

```text
<WORKSPACE>/
├── 00_rules/                  # Single source of truth (ENTRY.md, templates, core rules)
│   ├── ENTRY.md               # 1.5-page distilled rulebook — every AI reads this first
│   └── templates/             # New-project & staging-note templates
├── projects/                  # Your own work only (one folder per project, no external downloads)
├── opensource/                # Adopted GitHub repos, tools & skills (kept lean; prune replaced tools)
├── models_env/                # Runtime environments & configs (large weights stay on a fixed drive)
└── staging/                   # Fresh downloads awaiting decision (YYYYMMDD_name + 3-line note)
```

*(Chinese default folder names supported via `-Lang zh` / `--lang zh`: `00_規則`、`專案池`、`開源池`、`模型與環境`、`暫存區`.)*

### Core Governance Rules

1. **Single-Source Entry (`ENTRY.md`)**: Distill all operating rules into 1–2 pages of plain language. Every AI reads this one file before starting; **no AI may edit it without explicit human approval**.
2. **Staging Quarantine (`staging/`)**:
   - Every new download gets its own dated folder (`YYYYMMDD_name`) and a 3-line `NOTE.md` (*What is it? Why downloaded? Which project?*).
   - **Projects may NEVER import directly from `staging/`** — adopt it into `opensource/` first.
   - Items older than 30 days trigger a review reminder, never silent auto-deletion.
3. **Single-Copy Open-Source References (`opensource/`)**:
   - External tools live in `opensource/` once. Projects record paths only in `README.md` (`Active` vs `To Evaluate`) instead of copying repos into every project.
4. **Inside Every Project (4 Folders + 3 Lifecycle Stages)**:
   - Fixed layout: `README.md`, `STATE.md`, `raw_assets/` (**never modify or delete**), `work/` (disposable drafts & experiments), `scripts/`, `output/` (final releases only).
   - Lifecycle: **Prototype** (free to expand in `work/`) → **Freeze & Prune** (delete regenerable intermediates, lock final scripts & output) → **Stable** (new releases replace old ones).
5. **Write-As-You-Go Handoff (`STATE.md`)**:
   - Every project maintains a single `STATE.md` (max 100 lines, overwritten in place — never an append-only diary).
   - Update immediately after every milestone or file change (timestamp, model name, current progress, pending decisions, next action).
6. **Proactive One-Line Skill Proposal**:
   - After finishing any new task type, the AI must state in **one sentence** whether the workflow should become a reusable Skill (name + purpose, waiting for human approval) or explicitly say *"No Skill needed."*
7. **Biweekly Read-Only Health Check**:
   - Periodically audit all projects in read-only mode and output a compact traffic-light table (`🟢 Normal` / `🟡 Attention` / `🔴 Action Needed`) covering total size, `work/` bloat, days idle, stale `staging/` (>30d), and unused `opensource/` items. All deletions/moves require human sign-off.

---

## 30-Second Quickstart

All init scripts are **strictly non-destructive** (idempotent: create missing folders/templates only, never delete or overwrite existing files).

### Windows (PowerShell 5.1+)
```powershell
# Preview first (Dry-Run)
powershell -ExecutionPolicy Bypass -File scripts\init_workspace.ps1 -Root "C:\AI" -Lang en -DryRun

# Create English layout
powershell -ExecutionPolicy Bypass -File scripts\init_workspace.ps1 -Root "C:\AI" -Lang en

# Or create Traditional Chinese layout (00_規則 / 專案池 / 開源池 / 模型與環境 / 暫存區)
powershell -ExecutionPolicy Bypass -File scripts\init_workspace.ps1 -Root "C:\AI" -Lang zh
```

### macOS / Linux (Bash)
```bash
# Preview first (Dry-Run)
bash scripts/init_workspace.sh --root "$HOME/AI" --lang en --dry-run

# Create workspace
bash scripts/init_workspace.sh --root "$HOME/AI" --lang en
```

---

## 繁體中文簡介（個人 AI 工作站與多模型治理架構）

當你在同一台電腦上同時使用多顆 AI（Antigravity、Hermes、Claude Code、Codex、本地 Qwen 等），最容易遇到四個災難：**規則到處打架、資料夾無限膨脹、換模型就失憶、AI 越權亂改設定**。

**RaWu AI-Playground** 把實戰整理成一套零依賴、白話好懂的標準骨架：
- **五大頂層分區**：`00_規則`、`專案池`、`開源池`、`模型與環境`（大模型鎖定獨立磁碟不搬家）、`暫存區`。
- **一頁半唯一入口檔（`00_規則\入口.md`）**：任何 AI 開工只讀這一份就夠，未經本人批准禁止修改。
- **專案四夾＋三時期**：`原始素材`（永不改刪）／`過程`（可刪）／`腳本`／`成品`（只留定版）；經歷「試作期 → 定型修剪 → 穩定期」。
- **開源池單一正本**：專案只寫路徑引用、不複製進專案；暫存區滿 30 天催決定不自動刪。
- **隨做隨寫 `STATE.md`＋做完一句話提 Skill＋兩週唯讀健檢表**。

完整繁體中文範本見：[templates/00_rules/入口_繁中.md](templates/00_rules/入口_繁中.md)。

---

## License

MIT License — see [LICENSE](LICENSE).
