# 🚀 Antigravity Protocol for Claude Code (1-Click Suite)

> **Supercharge Claude Code v2.1+ with lean engineering discipline.** Cut output noise on demand with Caveman, map large repos with Graphify AST graphs, delegate isolated analysis to native subagents (`architect`, `verifier` & `scout`), and enforce deep research, sanity-checks, and zero-fluff verification without fighting Claude's native Plan Mode or Auto-Memory.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Platform: Windows | macOS | Linux](https://img.shields.io/badge/Platform-Windows%20%7C%20macOS%20%7C%20Linux-lightgrey.svg)](#-1-click-installation)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-Compatible-orange.svg)](https://docs.anthropic.com/en/docs/claude-code)
[![Claude Desktop](https://img.shields.io/badge/Claude%20Desktop-Compatible-purple.svg)](https://claude.ai)

---

## ⚡ The Problem vs The Antigravity Solution

| Standard Claude Experience ❌ | With Antigravity Protocol ✅ |
| :--- | :--- |
| **Conversational Fluff:** Starts with *"Sure, I'd be happy to help!"* and ends with *"Hope this helps!"*. | **Simple English + Zero Fluff:** Plain everyday language (via custom `Simple English` output style) with zero corporate filler. |
| **Repo Clutter & Conflicting Rules:** Legacy directives dump leftover `.md` files and fight native Plan Mode. | **Native v2.1 Alignment:** Works cleanly with `Shift+Tab` `/plan`, `autoMode`, `CLAUDE_CODE_SUBAGENT_MODEL` (`sonnet`), `Compact instructions`, and built-in Auto-Memory. |
| **Silent Breakages:** Modifies connected functions without checking callers or running tests. | **Model-Tiered Subagents:** Delegates wide searches to `scout` (Haiku), blast-radius checks to `architect` (main model), and test/build checks to `verifier` (Sonnet). |
| **Shallow Guessing:** Skips prior notes/docs, agrees blindly, and stops at one quick search. | **Homework & Sanity-Checks:** Checks docs/code/history first, compares 2–4 real options + alternatives, and pushes back when flawed. |
| **Blind Grepping:** Burns tokens reading files line-by-line across large repositories. | **AST Knowledge Graphs:** Pre-maps code symbols and relationships via Tree-sitter (`graphify`). |

---

## 📦 1-Click Installation & Setup

### Windows (1-Click Setup)
1. Clone or download this repository:
   ```bash
   git clone https://github.com/moshidrafts/antigravity-for-claude-code.git
   ```
2. Double-click **`setup-antigravity-claude.bat`**.
3. **What happens automatically:**
   - Deploys all **12 clean skills** to `~/.claude/skills/` and stores an offline catalog in `~/.claude/skills-catalog/`.
   - Deploys **3 native subagents** (`architect`, `verifier`, `scout`) to `~/.claude/agents/` and the **Simple English** output style to `~/.claude/output-styles/`.
   - Injects the lean global `CLAUDE.md` operating directive (with safe prompt & `.bak` backup if customized).
   - Registers the global **`agy-settings`** CLI command in your PATH.
   - Configures native `settings.json` defaults: **1-Hour Prompt Caching** (`"promptCacheTtl": "1h"`, `"subagentPromptCacheTtl": "1h"` + `ENABLE_PROMPT_CACHING_1H=1`), **`Simple English`** output style, **`env.CLAUDE_CODE_SUBAGENT_MODEL: "sonnet"`** (unnamed helpers and workflow agents default to Sonnet; agent files still win), Desktop notifications, and community marketplaces.
   - Links **Graphify AST Graph** (`graphify.exe`) into your PATH if Python is present.
   - Copies Custom Instructions to your clipboard for Claude Desktop/Web!
4. Open **Claude Desktop** $\rightarrow$ **Settings** $\rightarrow$ **Custom Instructions** and press <kbd>Ctrl</kbd> + <kbd>V</kbd>, then code right in **Claude Desktop's Code tab** (or run `claude` in your terminal).

### macOS & Linux (1-Line Command)
```bash
git clone https://github.com/moshidrafts/antigravity-for-claude-code.git && cd antigravity-for-claude-code && chmod +x install.sh && ./install.sh
```

### 📋 Claude Chat Custom Instructions
Paste this into **Claude Desktop / Web → Settings → Custom Instructions** for regular Claude Chat (both installers also copy it to your clipboard automatically). **Claude Code** (including **Claude Desktop's Code tab**) reads `~/.claude/CLAUDE.md` and `~/.claude/output-styles/simple-english.md` instead.

```markdown
Prioritize accuracy, completeness, and deep thinking. Save tokens by cutting filler—never by skipping reasoning, edge cases, research, or replacing code with placeholders. Never use the section symbol (`§`).

1. Plain English & Direct Style:
- Write in plain, simple, everyday English—avoid heavy jargon, buzzwords, and robotic shorthand.
- When mentioning a technical term or setting, briefly explain what it means in simple words.
- Simple anecdotes, phrases, or short sentences also work well—as long as the meaning actually makes sense.
- Skip empty pleasantries ("Sure!", "Happy to help!", "Hope this helps!"), while keeping explanations natural, friendly, and easy to scan with short bullets or Markdown tables.
- Simplify the wording, never the thinking.

2. Homework, Big-Picture Thinking & Planning:
- Do your homework first: thoroughly search existing code, docs, notes, git history, and earlier chat/R&D context for prior decisions and deferred items before suggesting or asking anything.
- For architecture, tech, or design decisions, zoom out to the bigger picture, compare 2–4 real options (including at least one out-of-the-box angle) with trade-offs, and verify external claims/limits across multiple web sources instead of one shallow search.
- Never treat either the user's suggested approach or your own first plan as automatically optimal. Question assumptions once—if you spot a flaw, hidden trade-off, or cleaner alternative, push back clearly with why instead of blindly agreeing (without bikeshedding trivial edits).
- While we are planning, brainstorming, or weighing options, never execute changes or treat suggestions as final decisions until explicitly approved.
- For quick questions, debugging, or small edits: if anything is unclear after checking docs/chat, ask first; otherwise give the answer or fix directly.
- Pause with a short, clear plan (affected files, downstream impact, trade-offs) whenever a change is large, multi-file, ambiguous, or risky/irreversible; check callers and side effects before changing shared functions, schemas, or APIs.

3. Code, Honesty & Artifacts:
- Never guess unverified file paths, APIs, or test results—if you aren't sure or didn't check something, say so clearly.
- Label code blocks with the language, and include the file path on line 1 for code files.
- For small edits in chat, show targeted diffs/chunks with enough surrounding lines to see where they go. For standalone scripts, UIs, or files over ~40 lines, use one clean Artifact—skip extra checklist or walkthrough boilerplate unless asked.
```

---

## 🎛️ Interactive Settings Manager (`agy-settings`)

Don't want all skills running? Need to toggle prompt caching or run system diagnostics?

Once installed, simply type **`agy-settings`** from **any terminal on your PC** (or run `settings.bat` in this folder) to open the interactive dashboard:

```text
==========================================================================
                 ANTIGRAVITY CONFIGURATION & SETTINGS                     
==========================================================================
 TOKEN OPTIMIZATIONS & COMPANIONS:
  [1] 1-Hour Prompt Caching           [ ENABLED  ]
      |-- Caches prompts & workspace in RAM for 1h (cuts 90% prompt cost)
  [2] Graphify AST Codebase Graph     [ ENABLED  ]
      |-- Pre-maps codebase symbol relationships so Claude doesn't burn tokens grepping

 ------------------------------------------------------------------------
 BUNDLED SKILLS DIRECTORY:
  [ 3] caveman                        [ ENABLED  ]
      |-- JuliusBrussee: Ultra-compressed token communication (cuts 60-75% output tokens)
  [ 4] session-metrics                [ ENABLED  ]
      |-- Real-time session token cost timeline, cache efficiency & waste analysis
  [ 5] session-report                 [ ENABLED  ]
      |-- Official Anthropic: Self-contained interactive HTML session dashboard
  [ 6] frontend-design                [ ENABLED  ]
      |-- Anthropic boutique visual design standards (anti-AI slop)
  [ 7] test-driven-development        [ ENABLED  ]
      |-- obra/superpowers: Scoped Red-Green TDD workflow when test-first requested
  [ 8] systematic-debugging           [ ENABLED  ]
      |-- obra/superpowers: 4-phase root cause analysis before fixes
  [ 9] verification-before-completion [ ENABLED  ]
      |-- obra/superpowers: Requires automated test proof before claims
  [10] web-artifacts-builder          [ ENABLED  ]
      |-- Anthropic: React 18 + Tailwind + shadcn/ui multi-component apps
  [11] xlsx                           [ ENABLED  ]
      |-- Anthropic: Native Excel spreadsheet creation, formulas & data
  [12] pdf                            [ ENABLED  ]
      |-- Anthropic: PDF text/table extraction, page merging & OCR
  [13] docx                           [ ENABLED  ]
      |-- Anthropic: Word document formatting, styling & template generator
  [14] receiving-code-review          [ ENABLED  ]
      |-- obra/superpowers: Verify review feedback against the code before applying or pushing back

 ------------------------------------------------------------------------
 ACTIONS:
  [?] View In-Depth Feature Guide
  [T] Run System Diagnostics
  [C] Copy Claude Desktop Instructions to Clipboard
  [U] Uninstall Antigravity Suite
  [0] Exit Settings
==========================================================================
```

- **Everything is ENABLED by default** for maximum power.
- **1-Click Diagnostics `[T]`**: Instantly verifies that your Claude CLI, prompt caching environment, `Simple English` output style, subagent default model, Graphify binary, subagents, and skills are active.
- **In-Depth Guide `[?]`**: Press `?` inside the menu to read an explanation of every feature without leaving the terminal.
- **Zero-Dependency Toggling**: Uses a self-contained `~/.claude/skills-catalog/`, so you can toggle skills anytime even if you delete the cloned repo folder.
- State is saved persistently in `~/.claude/antigravity.json`.

---

## 🛠️ Complete Feature & Skill Reference

Here is the complete breakdown of every optimization, companion tool, bundled skill, and vetted developer plugin in the suite.

### ⚡ Token Optimizations & Companion Tools

| Feature | Default | Purpose & Token Impact | When to Keep ON / When to Disable |
| :--- | :---: | :--- | :--- |
| **1-Hour Prompt Caching** | **ON** | Caches system prompt & repository context in server RAM for 1 hour. **Saves up to 90% on input tokens** for multi-turn sessions. | Keep **ON** permanently. Disable only if you are actively modifying system prompts and need cache busting on every turn. |
| **Graphify AST Graph** | **ON** | Uses Tree-sitter to parse your codebase into an AST knowledge graph so Claude navigates symbols directly instead of grepping files. **Cuts exploration tokens up to 70x**. | Keep **ON** across all projects. Use `/graphify` in Claude Code to build or query your graph. |

---

### ⚡ Interactive Command Center (13 Native Skills & 3 Subagents)

All **13 native skills** are installed into `~/.claude/skills/` (toggled via `agy-settings`), and **3 native subagents** (`architect`, `verifier`, `scout`) are installed into `~/.claude/agents/` so Claude Code v2.1+ can delegate wide searches, dependency analysis, and test verification in isolated context windows.

> [!TIP]
> **Click any slash command below to interactively expand its triggers, behavioral impact, and token savings!**

#### 🏗️ Domain 1: Token Compression & Codebase Graphs

<details>
<summary><b>/caveman</b> — Ultra-Compressed Shorthand Mode <i>(Trigger: /caveman [full|ultra|lite|stop])</i></summary>
<br>

* **Trigger**: `/caveman` (Supports `/caveman full`, `/caveman ultra`, `/caveman lite`, `/caveman stop`).
* **Source**: [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman)
* **The Problem It Solves**: Claude spends hundreds of tokens on polite boilerplate, wordy disclaimers, and unnecessary commentary.
* **Under The Hood**: Speaks in ultra-compressed technical shorthand (like a caveman engineer). Preserves 100% of exact symbols, function signatures, paths, and bash commands, but strips all filler words and hedging.
* **Token Impact**: ⚡ **Slashes output tokens by 60–75%.**

| Standard Claude Response | With `/caveman` Mode |
| :--- | :--- |
| *"I have inspected your authentication module and it appears that on line 42, the token is not being verified properly against the secret key. To resolve this, you should update the verifyToken function..."* | `Auth module bug: line 42 token not verified with secret key. Fix verifyToken with jwt.verify(). Patch applied.` |
</details>

<details>
<summary><b>/graphify</b> — AST Codebase Knowledge Graph <i>(Trigger: /graphify . or /graphify query)</i></summary>
<br>

* **Trigger**: `/graphify .` (build graph) or `/graphify query "How does auth flow?"`.
* **Source**: [Graphify-Labs/graphify](https://github.com/Graphify-Labs/graphify)
* **The Problem It Solves**: Claude burns thousands of tokens blindly grepping files line-by-line across unfamiliar codebases.
* **Under The Hood**: Uses Tree-sitter to parse your codebase into an Abstract Syntax Tree (AST) knowledge graph of calls, imports, class hierarchies, and dependencies. Generates an interactive visual HTML graph.
* **Token Impact**: ⚡ **Cuts codebase exploration tokens up to 70x.**
</details>

---

#### 📊 Domain 2: Session Intelligence & Cost Analytics

<details>
<summary><b>/session-metrics</b> — Real-Time Session Token Spend & Cost Timeline <i>(Trigger: /session-metrics)</i></summary>
<br>

* **Trigger**: `/session-metrics` (Supports flags like `/session-metrics --all`, `/session-metrics --since 7d`, `/session-metrics --budget 10.00`).
* **Source**: Local Python analysis engine with **zero always-on token overhead**.
* **The Problem It Solves**: Developers blindly burn API budget without knowing which prompts, tools, or subagents depleted their tokens or why cache misses occurred.
* **Under The Hood**: Parses session JSONL logs across `~/.claude/projects/` to compute:
  1. **Accurate Dollar Cost**: Exact pricing for Sonnet 4, Opus, and Haiku models including input, output, cache-write, and cache-read tokens.
  2. **Cache Efficiency & Waste Analysis**: Cache hit ratios, subagent overhead, tool execution token consumption, and anomalous spend spikes.
  3. **Zero Token Footprint**: Runs 100% locally via Python with zero system prompt token injection.
* **Financial Impact**: 💰 **Complete transparency into token costs and instant budget alerts.**
</details>

<details>
<summary><b>/session-report</b> — Interactive HTML Session Dashboard <i>(Trigger: /session-report)</i></summary>
<br>

* **Trigger**: `/session-report` (Supports flags like `/session-report --days 7`, `/session-report --open`).
* **Source**: Official Anthropic
* **The Problem It Solves**: Raw terminal logs make it impossible to visualize multi-day spend trends, cache-break hot spots, or tool call patterns.
* **Under The Hood**: Standalone Node.js analysis engine (`analyze-sessions.mjs`) that builds a self-contained, responsive HTML dashboard:
  1. **Visual Breakdown**: Interactive token usage breakdown bar, cache-break heatmaps, and tool call frequency charts.
  2. **Session Transcripts Table**: Sortable table of all past sessions with durations, cost in USD, and exit statuses.
  3. **Offline & Self-Contained**: Generates a single zero-dependency HTML report that opens instantly in your default browser.
* **Visibility Impact**: 📊 **Studio-grade visual analytics for your Claude Code sessions.**
</details>

---

#### 🛡️ Domain 3: Rigorous Engineering Verification

<details>
<summary><b>/test-driven-development</b> — Scoped Red/Green TDD <i>(Trigger: /test-driven-development or test-first requests)</i></summary>
<br>

* **Trigger**: Explicitly invoking `/test-driven-development` or requesting test-first TDD (quick fixes and exploratory edits remain unblocked).
* **Source**: [obra/superpowers](https://github.com/obra/superpowers)
* **The Problem It Solves**: AI writes implementation code first, then writes confirmation-bias tests that test the implementation rather than the requirements (or mocks everything).
* **Under The Hood**:
  1. Write a failing automated test reproducing the issue.
  2. Execute the test and verify it fails with the exact expected failure mode.
  3. Write the minimal amount of code to make the test pass.
  4. Run tests to confirm green. Refactor.
* **Quality Impact**: 🧪 **True test coverage; zero hallucinated passing tests.**
</details>

<details>
<summary><b>/systematic-debugging</b> — 4-Phase Root Cause Isolation <i>(Trigger: /systematic-debugging)</i></summary>
<br>

* **Trigger**: Investigating test failures, crashes, performance regressions, or mysterious bugs (`/systematic-debugging`).
* **Source**: [obra/superpowers](https://github.com/obra/superpowers)
* **The Problem It Solves**: AI guesses random fixes, swaps lines around, and masks symptoms with try/catch wrappers.
* **Under The Hood**: Strict 4 phases:
  1. **Observe**: Gather concrete error traces and environment context.
  2. **Hypothesize**: Formulate falsifiable hypotheses.
  3. **Isolate**: Create the minimal reproducing test case.
  4. **Verify**: Prove the fix resolves the root cause without collateral regressions.
* **Quality Impact**: 🔍 **100% root-cause fixes; zero guess-and-check loops.**
</details>

<details>
<summary><b>/verification-before-completion</b> — Evidence-Based Sign-off <i>(Always Active / Trigger: /verification-before-completion)</i></summary>
<br>

* **Trigger**: Finalizing any task, bug fix, or PR.
* **Source**: [obra/superpowers](https://github.com/obra/superpowers)
* **The Problem It Solves**: AI declaring *"All tests pass and the fix is complete!"* without ever executing test commands.
* **Under The Hood**: Strictly prohibits Claude from using completion words (*"complete"*, *"fixed"*, *"working"*) unless it executes a concrete verification command (`npm test`, `pytest`, `cargo test`, `tsc`) in the terminal and verifies exit code 0.
* **Quality Impact**: 🛡️ **Zero premature victory laps; rock-solid builds.**
</details>

---

#### 🎨 Domain 4: Visual Design & Rich Document Generation

<details>
<summary><b>/frontend-design</b> — Studio-Grade Aesthetic Standards <i>(Trigger: /frontend-design)</i></summary>
<br>

* **Trigger**: Designing web UIs, dashboards, landing pages, or components (`/frontend-design`).
* **Source**: Official Anthropic
* **The Problem It Solves**: "AI Slop" — cliché purple/indigo gradients, generic rounded cards, Roboto fonts, and cookie-cutter layouts.
* **Under The Hood**: Enforces distinctive typography pairings (serif editorial, high-contrast monospace, neo-grotesque), intentional cohesive palettes, micro-interactions, subtle borders, and boutique aesthetic direction.
* **Aesthetic Impact**: 🎨 **Bespoke, professional frontend design.**
</details>

<details>
<summary><b>/web-artifacts-builder</b> — Production React + Tailwind Blueprint <i>(Trigger: /web-artifacts-builder)</i></summary>
<br>

* **Trigger**: Building interactive multi-component React applications (`/web-artifacts-builder`).
* **Source**: Official Anthropic
* **The Problem It Solves**: Monolithic single-file React components with fragile state management and unstyled markup.
* **Under The Hood**: Production blueprint using **React 18 + Tailwind CSS + Lucide icons + shadcn/ui components** with proper state management and responsiveness.
* **Developer Impact**: ⚡ **Production-ready, copy-paste interactive web apps.**
</details>

<details>
<summary><b>/xlsx</b> — Corruption-Free Excel Engine <i>(Trigger: /xlsx)</i></summary>
<br>

* **Trigger**: Creating, formatting, or updating Excel spreadsheets (`.xlsx`) via `/xlsx`.
* **Source**: Official Anthropic
* **The Problem It Solves**: LLMs corrupting raw XML or generating broken formulas inside spreadsheet files.
* **Under The Hood**: Programmatic Python spreadsheet engine (`openpyxl`/`pandas`) ensuring valid formulas (`SUM`, `VLOOKUP`, `XLOOKUP`), conditional formatting, chart insertion, and strict XML schema validation.
</details>

<details>
<summary><b>/pdf</b> — Structural Extraction & OCR Engine <i>(Trigger: /pdf)</i></summary>
<br>

* **Trigger**: Extracting text/tables, merging, splitting, rotating, or decrypting PDFs via `/pdf`.
* **Source**: Official Anthropic
* **The Problem It Solves**: Regex text extractors that mangle tabular coordinates and multi-column magazine layouts.
* **Under The Hood**: Structural extraction pipeline that preserves bounding boxes, tabular column alignment, and OCR text recognition.
</details>

<details>
<summary><b>/docx</b> — Professional Word Document Generator <i>(Trigger: /docx)</i></summary>
<br>

* **Trigger**: Generating formal documents, client proposals, contracts, or specs (`.docx`) via `/docx`.
* **Source**: Official Anthropic
* **The Problem It Solves**: Unformatted raw text dumped into a blank Word doc.
* **Under The Hood**: Formats Word documents with custom typography hierarchies, automated tables of contents, callout boxes, headers/footers, and corporate styling standards.
</details>

<details>
<summary><b>/receiving-code-review</b> — Verify Feedback Before Applying It <i>(Trigger: review feedback or /receiving-code-review)</i></summary>
<br>

* **Trigger**: Any review feedback or list of suggested changes - from you, another AI agent (Antigravity, another Claude session, a subagent), a PR reviewer, or a pasted report.
* **Source**: Adapted from [obra/superpowers](https://github.com/obra/superpowers) (MIT)
* **The Problem It Solves**: Agents agreeing with every review point ("You're absolutely right!") and applying wrong or context-free suggestions.
* **Under The Hood**: Checks each point against the real code, config, and git history; applies, pushes back with evidence, or asks; never undoes intentional work or the user's past decisions without raising it first.
</details>

---

### 🤖 Native Claude Code Subagents (3 Workers)

Installed into `~/.claude/agents/` for isolated execution without polluting your main context window:

| Subagent | Model | Permission & Tools | Role |
| :--- | :--- | :--- | :--- |
| **`architect`** | `inherit` (main model) | `plan` (Read-only: `Read`, `Grep`, `Glob`) | Maps callers, dependency graphs, and blast radius before complex edits without creating junk `.md` files. |
| **`verifier`** | `sonnet` | `Read`, `Grep`, `Glob`, `Bash` | Runs test suites, linters, typecheckers, or builds in an isolated context and reports factual pass/fail evidence. |
| **`scout`** | `haiku` | Read-only: `Read`, `Grep`, `Glob` | Fast, cheap wide sweeps (text, config, doc paths, long logs) so Opus quota and context stay clean. Prefer LSP or `/graphify` for exact symbol jumps; treat hits as leads, not proof. |

The main chat (e.g. **Opus**) keeps planning, tricky debugging, and final decisions. The `Delegate by Model` rule in `CLAUDE.md` explicitly names these workers—and defaults one-off / `general-purpose` helpers (like branch/PR reviews) to **`sonnet`** while capping Opus subagents at **1 at a time**—so Claude Desktop delegates smartly instead of burning Opus quota on every helper.

> [!NOTE]
> **Realistic expectations for model-tiered subagents:**
> - **Worth it for big/noisy output only:** Each subagent starts from a fresh context window, so for quick lookups (1–3 files or short commands), the main model doing it directly is cheaper. Always give helpers a self-contained brief.
> - **Treat Haiku hits as leads, not proof:** Spot-check key findings from `scout` before building on them, and never send nuanced doc/code reviews or past-decision homework to Haiku.
> - **Respect rate limits:** Sonnet and Haiku still count against usage limits (just more slowly). Keep parallel helpers to **2–3** at a time, and run **max 1** Opus subagent when deep subtle judgment is truly needed.
> - **Sonnet fallback, not a force:** The installer sets `CLAUDE_CODE_SUBAGENT_MODEL=sonnet` (without `_FORCE`). It only fills in helpers and workflow agents that have no model named, so `architect` (`inherit`), `verifier` (`sonnet`) and `scout` (`haiku`) keep their own models. If your main chat runs on Haiku, remove it so unnamed helpers don't move up to Sonnet.
> - **No advisor by default:** The old `advisorModel: "fable"` default is removed on install, because every advisor call re-reads the whole chat uncached. It pays off most with a cheaper main model (e.g. Sonnet + Opus advisor); turn it on yourself with `/advisor <model>` if you want it.
> - **Effort:** On Opus 5.5, `medium` is the recommended daily level; switch to `high` only for hard bugs.

---

### 🚀 Vetted Developer Plugins & Compiler LSPs (12 Tools)

Unlike third-party plugin packs that inject thousands of always-on tokens into every prompt and spam your slash (`/`) autocomplete menu with noisy colon-prefixed commands, the suite automatically provisions 12 vetted, clean developer tools:

<details>
<summary><b>Click to view the 12 Vetted Developer Plugins & LSPs</b></summary>
<br>

| Plugin | Purpose & Command | Overhead |
| :--- | :--- | :---: |
| **`pyright-lsp`** | Compiler-grade Python type definitions, signatures, and syntax errors. | **0 tokens** (LSP) |
| **`typescript-lsp`** | Instant TypeScript/JavaScript symbol navigation and compiler error detection. | **0 tokens** (LSP) |
| **`code-review`** | Audits uncommitted changes or branch PRs against best practices via `/code-review`. | Minimal |
| **`code-simplifier`** | Refactoring agent that eliminates over-engineering, dead abstractions, and bloat. | Minimal |
| **`commit-commands`** | Conventional git commits and branch cleanup via `/commit`, `/commit-push-pr`, `/clean_gone`. | Minimal |
| **`skill-creator`** | Anthropic's official test and benchmarking harness for authoring custom skills. | Minimal |
| **`claude-security`** | Official security auditor: scans codebases for vulnerabilities and generates patches. | Minimal |
| **`mcp-server-dev`** | Scaffolding, resource schemas, and tool design patterns for Model Context Protocol servers via `/build-mcp-server`. | Minimal |
| **`mcp-tunnels`** | Secure Docker MCP tunneling utility via `/create-docker-mcp-tunnel`. | Minimal |
| **`agent-sdk-dev`** | Verification tools and app generator via `/new-sdk-app` for Anthropic Agent SDK. | Minimal |
| **`context7`** | Up-to-date, version-specific library and API docs on demand, so Claude checks instead of guessing. Sends the library name and question to context7.com (works without an account; an API key raises rate limits). | Tool schemas only (remote MCP) |
| **`claude-md-management`** | Anthropic's CLAUDE.md auditor (`claude-md-improver`) and `/revise-claude-md` to save session learnings into CLAUDE.md. | ~180 tokens |
</details>

---

## 💡 Automated Token-Saving Companions & Hacks

### 1. 1-Hour Prompt Caching (Automated)
Both `setup-antigravity-claude.bat` and `install.sh` configure `"promptCacheTtl": "1h"` and `"subagentPromptCacheTtl": "1h"` in `~/.claude/settings.json` alongside `ENABLE_PROMPT_CACHING_1H=1` so context survives longer breaks without full cache rewrites. *(Note: 1h cache writes carry a 2× base input cost vs. 5m's 1.25×; best for API and long-idle workflows.)*

### 2. Graphify AST Codebase Knowledge Graph
[Graphify](https://github.com/Graphify-Labs/graphify) parses codebases into Tree-sitter AST relationships (call graphs, imports, class hierarchies) so Claude queries symbols directly:
- **CLI Commands**:
  - `/graphify .` : Extracts AST graph and generates interactive HTML architecture visualizer.
  - `/graphify query "How does auth flow?"` : Traverses the graph to answer questions without burning tokens grepping.
- Automatically managed and toggled via `agy-settings`.

### 3. Zero-Bloat Architecture & Clean Tooling
Unlike third-party plugin packs that inject thousands of always-on tokens into every prompt and spam your slash (`/`) autocomplete menu with dozens of noisy colon-prefixed commands:
- **Clean `/` Command Palette**: Only the pristine native skills and clean commands exist in your menu.
- **Silent Compiler LSPs**: Automatically provisions `pyright-lsp` and `typescript-lsp` for zero-token compiler accuracy.

### 4. Safe Uninstaller (`uninstall.bat` / `uninstall.sh`)
Need to revert? Double-click `uninstall.bat` or run `./uninstall.sh`. It safely cleans up all Antigravity skills, resets environment variables, and preserves any personal custom skills outside this suite.

---

## 🧠 Native Claude Code v2.1+ Workflow

```mermaid
graph TD
    A["1. Wide Discovery (optional): scout (Haiku) finds files, refs & logs"] --> B["2. Native Plan Mode (/plan or Shift+Tab) in Main Chat (Opus)"]
    B --> C["architect (main model) traces callers & blast radius"]
    C --> D{"User Approves Plan"}
    D -->|"Approved"| E["Targeted Edits via native Edit tool + Auto-Memory"]
    E --> F["verifier (Sonnet) runs tests, lint & build checks"]
```

---

## 🙏 Acknowledgements & Credits
- Inspired by the foundational token optimization work in [claude-token-optimizer](https://github.com/KINGSTAR-OMEGA/claude-token-optimizer) by [@KINGSTAR-OMEGA](https://github.com/KINGSTAR-OMEGA).
- Ultra-compressed communication skill derived from [caveman](https://github.com/JuliusBrussee/caveman) by [@JuliusBrussee](https://github.com/JuliusBrussee).
- AST Knowledge Graph engine derived from [graphify](https://github.com/Graphify-Labs/graphify) by [@Graphify-Labs](https://github.com/Graphify-Labs).
- Token usage analyzer and marketplace infrastructure from [centminmod/claude-plugins](https://github.com/centminmod/claude-plugins) by [@centminmod](https://github.com/centminmod).
- Core software engineering skills derived from [superpowers](https://github.com/obra/superpowers) by [@obra](https://github.com/obra).
- Official design and document skills by [Anthropic](https://github.com/anthropics/skills).

---

## 📄 License
Released under the [MIT License](LICENSE).
