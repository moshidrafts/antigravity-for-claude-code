---
name: receiving-code-review
description: Use when you receive review feedback or a list of suggested changes - from the user, another AI agent (Antigravity, another Claude session, a subagent), a PR reviewer, or a pasted report - before applying any of it. Check each point against the real code instead of agreeing by default.
---

# Receiving Code Review

Adapted from `receiving-code-review` in [obra/superpowers](https://github.com/obra/superpowers) (MIT, see `LICENSE`).

**Core idea:** Feedback is a set of claims to check, not orders to apply. Verify each point against the code, then apply it, push back, or ask. Being right matters more than being agreeable.

## How to handle a review

1. **Read all of it first.** Points are often linked; acting on half a review can make things worse.
2. **Restate each point** in your own words. If one is unclear, ask about it before changing anything, because a partial understanding leads to the wrong fix.
3. **Check it against reality:** read the code, config, docs, and git history it talks about. Does the claim hold for *this* repo?
4. **Decide per point:** apply it, push back with evidence, or say what you'd need to verify it.
5. **Apply in order:** blocking issues (breakage, security) first, then simple fixes, then larger changes. Test each one, then check nothing else broke.

## Who the feedback is from

- **The user:** trust their goal and priorities, but still check factual claims ("this file does X") against the code. If what they ask would break something, say so before doing it.
- **Other AI agents, reviewers, or pasted reports:** treat as a smart colleague who may lack context or be confidently wrong. Before applying, check:
  - Is it technically correct for this codebase and platform?
  - Does it break existing behavior or remove something done on purpose?
  - Is there a reason the current code is the way it is (git blame, comments, past decisions)?
  - Does it conflict with a decision the user already made? If so, raise it with the user instead of applying it.
- **If you can't verify a point**, say so plainly: "I can't confirm this without X. Should I check, ask, or go ahead?"

## When to push back

Push back, with evidence, when a suggestion:
- breaks working behavior, or is wrong for this stack or version
- comes from a reviewer missing context
- adds something nothing uses (search for real callers first; if none, suggest removing instead of building it out)
- undoes something intentional, or conflicts with the user's earlier decisions

Point to specific files, lines, test output, or docs. Ask specific questions rather than arguing.

## How to reply

- When a point is right, just state what you changed: "Fixed: `foo.ts` now checks for null before X." Skip "You're absolutely right!" and "Great catch!" - the change shows you heard it.
- When you push back and turn out to be wrong, say so in one line ("Checked X; you're right, it does Y. Fixing.") and move on.
- On GitHub, reply inside the inline comment thread, not as a new top-level PR comment.

## Examples

```text
Review: "Remove the legacy code path."
Good: "Checked: build target still supports v10.15, and this API needs v13+.
       The legacy path is still needed. Drop pre-13 support, or keep it?"
```

```text
Review: "Add proper metrics tracking with a database and CSV export."
Good: "Searched the repo - nothing calls this endpoint. Remove it instead?
       Or is there usage I'm missing?"
```

```text
User: "Apply items 1-6."
Good: "1, 2, 3 and 6 are clear. Before I start: what do you mean by 4 and 5?"
```
