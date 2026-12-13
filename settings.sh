#!/usr/bin/env bash
# Interactive Settings Manager for Antigravity-Claude Suite (macOS / Linux)

CLAUDE_DIR="$HOME/.claude"
SKILLS_DIR="$CLAUDE_DIR/skills"
DISABLED_DIR="$CLAUDE_DIR/skills-disabled"
CATALOG_DIR="$CLAUDE_DIR/skills-catalog"
CONFIG_FILE="$CLAUDE_DIR/antigravity.json"
BIN_DIR="$CLAUDE_DIR/bin"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$SKILLS_DIR" "$DISABLED_DIR" "$CATALOG_DIR" "$BIN_DIR"

ALL_SKILLS=(
    "caveman"
    "session-metrics"
    "session-report"
    "frontend-design"
    "test-driven-development"
    "systematic-debugging"
    "verification-before-completion"
    "web-artifacts-builder"
    "xlsx"
    "pdf"
    "docx"
    "receiving-code-review"
)

declare -A SKILL_DESC
SKILL_DESC["caveman"]="JuliusBrussee: Ultra-compressed token communication (cuts 60-75% output tokens)"
SKILL_DESC["session-metrics"]="Real-time session token cost timeline, cache efficiency & waste analysis"
SKILL_DESC["session-report"]="Official Anthropic: Self-contained interactive HTML session dashboard"
SKILL_DESC["frontend-design"]="Anthropic boutique visual design standards (anti-AI slop)"
SKILL_DESC["test-driven-development"]="obra/superpowers: Scoped Red-Green TDD workflow when test-first requested"
SKILL_DESC["systematic-debugging"]="obra/superpowers: 4-phase root cause analysis before fixes"
SKILL_DESC["verification-before-completion"]="obra/superpowers: Requires automated test proof before claims"
SKILL_DESC["web-artifacts-builder"]="Anthropic: React 18 + Tailwind + shadcn/ui multi-component apps"
SKILL_DESC["xlsx"]="Anthropic: Native Excel spreadsheet creation, formulas & data"
SKILL_DESC["pdf"]="Anthropic: PDF text/table extraction, page merging & OCR"
SKILL_DESC["docx"]="Anthropic: Word document formatting, styling & template generator"
SKILL_DESC["receiving-code-review"]="obra/superpowers: Verify review feedback against the code before applying or pushing back"

toggle_skill() {
    local skill="$1"
    if [ -d "$SKILLS_DIR/$skill" ]; then
        mv "$SKILLS_DIR/$skill" "$DISABLED_DIR/$skill"
        echo "Disabled $skill"
    elif [ -d "$DISABLED_DIR/$skill" ]; then
        mv "$DISABLED_DIR/$skill" "$SKILLS_DIR/$skill"
        echo "Enabled $skill"
    elif [ -d "$CATALOG_DIR/$skill" ]; then
        cp -r "$CATALOG_DIR/$skill" "$SKILLS_DIR/$skill"
        echo "Enabled $skill"
    fi
}

remove_line_from_file() {
    local pattern="$1"
    local file="$2"
    [ -f "$file" ] || return 0
    if [[ "$OSTYPE" == "darwin"* ]]; then
        sed -i '' "$pattern" "$file" 2>/dev/null || true
    else
        sed -i "$pattern" "$file" 2>/dev/null || true
    fi
}

toggle_caching() {
    local enable_cache=0
    if [ "$ENABLE_PROMPT_CACHING_1H" = "1" ]; then
        export ENABLE_PROMPT_CACHING_1H=0
        remove_line_from_file '/ENABLE_PROMPT_CACHING_1H/d' "$HOME/.bashrc"
        remove_line_from_file '/ENABLE_PROMPT_CACHING_1H/d' "$HOME/.zshrc"
    else
        enable_cache=1
        export ENABLE_PROMPT_CACHING_1H=1
        echo "export ENABLE_PROMPT_CACHING_1H=1" >> "$HOME/.bashrc"
        [ -f "$HOME/.zshrc" ] && echo "export ENABLE_PROMPT_CACHING_1H=1" >> "$HOME/.zshrc"
    fi
    if command -v python3 >/dev/null 2>&1; then
        python3 -c '
import json, os, sys
enable = sys.argv[1] == "1"
p = os.path.expanduser("~/.claude/settings.json")
data = {}
if os.path.exists(p):
    try:
        with open(p, "r", encoding="utf-8") as f: data = json.load(f)
    except Exception: data = {}
if enable:
    data["promptCacheTtl"] = "1h"
    data["subagentPromptCacheTtl"] = "1h"
else:
    data.pop("promptCacheTtl", None)
    data.pop("subagentPromptCacheTtl", None)
with open(p, "w", encoding="utf-8") as f: json.dump(data, f, indent=2, ensure_ascii=False)
' "$enable_cache" 2>/dev/null || true
    fi
}

show_guide() {
    clear
    echo "=========================================================================="
    echo "               IN-DEPTH FEATURE & SETTINGS GUIDE                          "
    echo "=========================================================================="
    cat << 'EOF'
TOKEN OPTIMIZATIONS & COMPANIONS:
--------------------------------------------------------------------------
1. 1-Hour Prompt Caching (ENABLE_PROMPT_CACHING_1H=1)
   - Caches system prompts and repo context in server RAM for 1 hour.
   - Saves up to 90% on input tokens during back-and-forth debugging sessions.

2. Graphify AST Codebase Graph
   - Pre-maps your codebase AST relationships so Claude navigates symbols
     directly instead of grepping files.

NATIVE SUBAGENTS (~/.claude/agents/):
--------------------------------------------------------------------------
* architect: Read-only Plan Mode dependency & blast-radius analyst.
* verifier:  Isolated test, lint, and build verification worker (Sonnet).
* scout:     Fast read-only file/grep/log search worker (Haiku).

BUNDLED SKILLS:
--------------------------------------------------------------------------
3. caveman: JuliusBrussee ultra-compressed token communication (cuts 60-75% output tokens).
4. session-metrics: Real-time session token cost timeline, cache efficiency & waste analysis.
5. session-report: Official Anthropic interactive HTML session dashboard.
6. frontend-design: Anthropic boutique visual design standards (anti-AI slop).
7. test-driven-development: obra/superpowers: Scoped Red-Green TDD when test-first requested.
8. systematic-debugging: 4-phase root cause analysis before making fixes.
9. verification-before-completion: Requires automated test proof before claims.
10. web-artifacts-builder: React 18 + Tailwind + shadcn/ui multi-component apps.
11. xlsx: Excel spreadsheet creation, formulas, and data cleaning.
12. pdf: PDF table extraction, page merging, and OCR.
13. docx: Word document formatting, styling, and templates.
14. receiving-code-review: Checks review feedback (from you, other agents, or PRs) against the code before applying it.
==========================================================================
EOF
    read -r -p "Press Enter to return..." dummy || return 0
}

run_diagnostics() {
    clear
    echo "=========================================================================="
    echo "                 ANTIGRAVITY SYSTEM DIAGNOSTICS                           "
    echo "=========================================================================="
    if command -v claude >/dev/null 2>&1; then
        cVer=$(claude --version 2>&1 | head -n 1)
        echo -e "  \033[32m[+]\033[0m Claude Code CLI:       Found ($cVer)"
    else
        echo -e "  \033[33m[!]\033[0m Claude Code CLI:       Not found in PATH"
    fi

    local json_cache=""
    if [ -f "$CLAUDE_DIR/settings.json" ] && grep -q '"promptCacheTtl"[[:space:]]*:[[:space:]]*"1h"' "$CLAUDE_DIR/settings.json" 2>/dev/null; then
        json_cache="1h"
    fi
    if [ "$ENABLE_PROMPT_CACHING_1H" = "1" ] || [ "$json_cache" = "1h" ]; then
        echo -e "  \033[32m[+]\033[0m 1-Hour Prompt Caching: ACTIVE (settings.json promptCacheTtl=1h / env)"
    else
        echo -e "  \033[90m[!]\033[0m 1-Hour Prompt Caching: INACTIVE"
    fi

    if command -v graphify >/dev/null 2>&1; then
        echo -e "  \033[32m[+]\033[0m Graphify AST CLI:      Installed ($(graphify --version 2>&1 || echo 'present'))"
    else
        echo -e "  \033[90m[!]\033[0m Graphify AST CLI:      Not installed (pip install graphifyy)"
    fi

    if [ -f "$CLAUDE_DIR/CLAUDE.md" ]; then
        echo -e "  \033[32m[+]\033[0m Global CLAUDE.md:      PRESENT (~/.claude/CLAUDE.md)"
    else
        echo -e "  \033[31m[!]\033[0m Global CLAUDE.md:      MISSING"
    fi

    activeCount=0
    for s in "${ALL_SKILLS[@]}"; do
        [ -d "$SKILLS_DIR/$s" ] && ((activeCount++))
    done
    echo -e "  \033[32m[+]\033[0m Active Skills:         $activeCount/${#ALL_SKILLS[@]} toggled skills (+graphify)"

    agentCount=0
    for ag in "architect.md" "verifier.md" "scout.md"; do
        [ -f "$CLAUDE_DIR/agents/$ag" ] && ((agentCount++))
    done
    echo -e "  \033[32m[+]\033[0m Native Subagents:      $agentCount/3 installed (architect, verifier, scout)"

    if [ -f "$CLAUDE_DIR/output-styles/simple-english.md" ] && grep -q '"outputStyle"[[:space:]]*:[[:space:]]*"Simple English"' "$CLAUDE_DIR/settings.json" 2>/dev/null; then
        echo -e "  \033[32m[+]\033[0m Output Style:          Simple English (ACTIVE)"
    fi
    if grep -q '"CLAUDE_CODE_SUBAGENT_MODEL"' "$CLAUDE_DIR/settings.json" 2>/dev/null; then
        echo -e "  \033[32m[+]\033[0m Subagent Default:      Set via CLAUDE_CODE_SUBAGENT_MODEL"
    else
        echo -e "  \033[90m[!]\033[0m Subagent Default:      main model (CLAUDE_CODE_SUBAGENT_MODEL not set)"
    fi
    if grep -q '"advisorModel"' "$CLAUDE_DIR/settings.json" 2>/dev/null; then
        echo -e "  \033[33m[i]\033[0m Advisor Model:         Configured (extra usage on every advisor call)"
    fi

    if command -v claude >/dev/null 2>&1; then
        mCount=$(claude plugin marketplace list 2>&1 | grep -c "^  >" || true)
        echo -e "  \033[32m[+]\033[0m Claude Marketplaces:   $mCount configured"
        pCount=$(claude plugin list 2>&1 | grep -c "^  >" || true)
        echo -e "  \033[32m[+]\033[0m Claude Code Plugins:   $pCount installed (clean developer suite & compiler LSPs)"
    fi

    if command -v agy-settings >/dev/null 2>&1 || [ -f "$BIN_DIR/agy-settings" ]; then
        echo -e "  \033[32m[+]\033[0m Global agy-settings:   AVAILABLE ('agy-settings' in any terminal)"
    else
        echo -e "  \033[33m[!]\033[0m Global agy-settings:   Not linked"
    fi

    echo "=========================================================================="
    read -r -p "Press Enter to return..." dummy || return 0
}

while true; do
    clear
    echo "=========================================================================="
    echo "                 ANTIGRAVITY CONFIGURATION & SETTINGS                     "
    echo "=========================================================================="
    echo "  Toggle token optimizations, AST tools, and active skills anytime.      "
    echo ""

    if [ "$ENABLE_PROMPT_CACHING_1H" = "1" ]; then
        echo -e "  [1] 1-Hour Prompt Caching           \033[32m[ ENABLED  ]\033[0m"
    else
        echo -e "  [1] 1-Hour Prompt Caching           \033[90m[ DISABLED ]\033[0m"
    fi
    echo -e "      \033[90m|-- Caches prompts & workspace in RAM for 1h (cuts 90% prompt cost)\033[0m"

    echo -e "  [2] Graphify AST Codebase Graph     \033[90m[ OPTIONAL ]\033[0m"
    echo -e "      \033[90m|-- Pre-maps codebase symbol relationships so Claude doesn't burn tokens grepping\033[0m"

    echo " ------------------------------------------------------------------------"
    echo " BUNDLED SKILLS:"
    idx=3
    for s in "${ALL_SKILLS[@]}"; do
        if [ -d "$SKILLS_DIR/$s" ]; then
            printf "  [%2d] %-30s \033[32m[ ENABLED  ]\033[0m\n" "$idx" "$s"
        else
            printf "  [%2d] %-30s \033[90m[ DISABLED ]\033[0m\n" "$idx" "$s"
        fi
        desc="${SKILL_DESC[$s]}"
        if [ -n "$desc" ]; then
            printf "      \033[90m|-- %s\033[0m\n" "$desc"
        fi
        ((idx++))
    done

    echo " ------------------------------------------------------------------------"
    echo "  [?] View In-Depth Feature Guide"
    echo "  [T] Run System Diagnostics"
    echo "  [C] Copy Custom Instructions to Clipboard"
    echo "  [U] Run Uninstaller"
    echo "  [0] Exit"
    echo "=========================================================================="
    if ! read -r -p "Select option (0-14, ?, T, C, U): " opt; then
        exit 0
    fi

    case "$opt" in
        1) toggle_caching ;;
        2)
            if command -v graphify >/dev/null 2>&1; then
                toggle_skill "graphify"
            else
                echo "Graphify CLI not detected. To install: pip install graphifyy"
                read -p "Install graphifyy now via pip? (y/N): " gAns
                if [[ "$gAns" =~ ^[Yy]$ ]]; then
                    pip install graphifyy && toggle_skill "graphify"
                fi
            fi
            ;;
        3) toggle_skill "caveman" ;;
        4) toggle_skill "session-metrics" ;;
        5) toggle_skill "session-report" ;;
        6) toggle_skill "frontend-design" ;;
        7) toggle_skill "test-driven-development" ;;
        8) toggle_skill "systematic-debugging" ;;
        9) toggle_skill "verification-before-completion" ;;
        10) toggle_skill "web-artifacts-builder" ;;
        11) toggle_skill "xlsx" ;;
        12) toggle_skill "pdf" ;;
        13) toggle_skill "docx" ;;
        14) toggle_skill "receiving-code-review" ;;
        \?) show_guide ;;
        t|T) run_diagnostics ;;
        c|C)
            CUSTOM_INSTRUCTIONS=$(cat << 'EOF'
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
EOF
)
            printf '%s' "$CUSTOM_INSTRUCTIONS" | pbcopy 2>/dev/null || printf '%s' "$CUSTOM_INSTRUCTIONS" | xclip -selection clipboard 2>/dev/null || printf '%s' "$CUSTOM_INSTRUCTIONS" | wl-copy 2>/dev/null || true
            echo "Copied to clipboard!"
            sleep 1
            ;;
        u|U)
            bash "$SCRIPT_DIR/uninstall.sh"
            exit 0
            ;;
        0) exit 0 ;;
        *) sleep 1 ;;
    esac
done
