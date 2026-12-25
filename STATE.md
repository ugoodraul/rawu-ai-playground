# RaWu AI-Playground

> 鐵則：任何 AI 接手前先讀本檔；**隨做隨寫，不等離開才寫**（每完成一小段、做完一個決定、改完一份檔案立刻覆寫更新；全檔上限 100 行，不追加流水帳）。

## 狀態快照
- **目標**：將個人 AI 工作站五大資料夾與多模型治理架構整理成乾淨、去個資、跨平台（Windows／macOS／Linux）的 GitHub MIT 開源專案 `rawu-ai-playground`。
- **階段**：測試完成（待拉烏批准後建立 GitHub Repo 並 `git push`）
- **鎖定決策與禁區**：
  - 專案內嚴禁出現任何個人真實路徑、帳號、金鑰、私密專案名稱或本機裝置資訊（實測掃描 0 外洩）。
  - 未經拉烏明確指示，禁止執行 `git push` 或對外發布。
- **驗證指令**：
  - `powershell -ExecutionPolicy Bypass -File scripts\init_workspace.ps1 -Root "<temp_dir>" -Lang zh -DryRun`

## 最新交接
- **更新者與時間**：Antigravity（Gemini Neon） | 2026-12-24 02:23
- **本次完成（做到哪裡）**：
  1. 完成全套開源檔案：`README.md`、`LICENSE`（MIT）、`.gitignore`、中英去個資範本（`templates/00_rules/`、`templates/project/`、`templates/staging/`）、跨平台初始化腳本（`scripts/init_workspace.ps1`、`scripts/init_workspace.sh`）。
  2. 沙盒 5 項實測全數 `[PASS]`：英文 DryRun（不建檔）、英文實建、英文重複執行冪等略過、繁中實建（五區與範本零亂碼）、全專案去個資掃描 0 筆外洩。
- **目前卡點 / 待決定事項**：
  - 等拉烏審閱後決定何時執行 `git init` 並推送至 GitHub `ugoodraul/rawu-ai-playground`。
- **下一步動作（Next Action）**：
  - 獲得批准後初始化 Git 並推送到 GitHub（或依拉烏回饋微調 README 文案）。
