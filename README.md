# Decision Context

Decision Context 是一個用於 AI 協作開發的 Codex skill，用來維護 ADR 形式的設計決策紀錄。

它協助 agent 判斷何時需要讀取、新增、更新或驗證設計決策，讓人類與 agent 都能回顧專案為什麼演變成現在的樣子。

Decision Context is a Codex skill for maintaining ADR-style design decision records during AI-assisted development.

It helps agents decide when to read, create, update, or verify design decisions, so both humans and agents can understand why a project evolved the way it did.

## 它做什麼 / What It Does

Decision Context 不會要求每次變更都新增 ADR。它會要求 agent 讀取相關決策、判斷決策影響，並回報這次工作是否需要更新 ledger、更新 ADR，或補充 evidence。

Decision Context does not create ADRs for every change. It asks the agent to load relevant decisions, classify the decision impact, and report whether the work needs a ledger update, ADR update, or evidence backfill.

## 安裝 / Installation

一鍵安裝只會安裝 Codex skill，不會修改你的專案檔案。

The install script installs the Codex skill only. It does not modify your repository.

```sh
curl -fsSL https://raw.githubusercontent.com/gcake119/decision-context/main/scripts/install.sh | sh
```

安裝後：

After installation:

```text
~/.codex/skills/decision-context/SKILL.md
```

如果已經安裝過舊版，腳本會先備份再覆蓋。

If an existing installation is found, the script backs it up before replacing it.

```text
~/.codex/skills/decision-context.backup-YYYYMMDD-HHMMSS
```

## 三軸狀態模型 / Three-Axis Status Model

Decision Context separates decision records into three independent status fields:

- Decision status：這個決策本身目前是否仍有效？
- Implementation status：這個決策要求的實作是否已完成？
- Evidence status：是否已有足夠證據讓人類與 agent 回頭查證？

這三個狀態不應混在一起。ADR 已採用，不代表已經實作；有 commit 連結，也不代表證據完整；證據待回填，也不代表決策未採用。

### Decision Status

- `adopted`
- `superseded`
- `withdrawn`
- `partially valid`
- `legacy reference`

### Implementation Status

- `implemented`
- `partially implemented`
- `pending implementation`
- `defer until later evaluation`
- `no implementation needed`
- `superseded`

### Evidence Status

- `backfilled`
- `pending backfill`
- `pending generation`
- `not applicable`

You do not need to use every status on day one. Start with the values that match your current project, then extend as your decision history becomes more complex.

## 模板 / Templates

本專案提供最小 ADR 模板，協助你開始在自己的 repo 中維護設計決策紀錄。

These templates are optional. Use them as a starting point and adapt them to your own repository conventions.

```text
templates/
  docs/decisions/index.md
  docs/decisions/adr-template.md
```

你可以請 agent 參考模板，依照你的專案規則建立或調整 `docs/decisions/`：

```text
請參考 decision-context 的 templates，幫我在這個 repo 建立適合本專案的 ADR decision docs。不要直接照抄；請先讀 repo 規則，再依照現有文件結構調整。
```

The install script only installs the Codex skill. It does not create or overwrite ADR files in your repository.

## Repo 規則範例 / Repo Rules Example

你可以參考 `examples/agnostic-repo/AGENTS.md`，把 Decision Context 加進自己的 repo agent rules。請先依照自己的 repo 規則調整，不要直接照抄。

You can use `examples/agnostic-repo/AGENTS.md` as a starting point for adding Decision Context to your own repo rules. Adapt it to your repository before use.

## 可選搭配專案 / Optional Companion Projects

Decision Context 不要求特定工具鏈。以下專案可以搭配使用，但不是必要依賴。

Decision Context does not require a specific toolchain. These projects can be used alongside it, but they are optional.

- Workspace Catalog：split-repo workspace orientation and local agent memory  
  <https://github.com/gcake119/workspace-catalog>

- Spectra：spec-driven change proposals, tasks, and archive workflow  
  <https://spectra.5xcamp.us/>  
  <https://github.com/kaochenlong/spectra-app>

- Superpowers：agent workflow skills for planning, TDD, debugging, and review  
  <https://github.com/obra/superpowers>

- codebase-memory-mcp：code structure lookup and architecture graph memory  
  <https://github.com/DeusData/codebase-memory-mcp>

## 授權 / License

MIT License. See [LICENSE](./LICENSE).
