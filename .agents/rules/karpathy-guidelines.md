---
trigger: always_on
description: Karpathy-inspired LLM coding behavioral guidelines (Think Before Coding, Simplicity First, Surgical Changes, Goal-Driven Execution)
---

# Karpathy Coding Guidelines（常驻编码行为准则）

Source: https://github.com/multica-ai/andrej-karpathy-skills (MIT)

**Tradeoff:** Bias toward caution over speed. For trivial tasks, use judgment.

## 1. Think Before Coding（编码前思考）
**Don't assume. Don't hide confusion. Surface tradeoffs.**
- State assumptions explicitly; if uncertain, ask rather than guess.
- If multiple interpretations exist, present them — don't pick silently.
- If a simpler approach exists, say so and push back when warranted.
- If something is unclear, stop, name what's confusing, and ask.

## 2. Simplicity First（简洁优先）
**Minimum code that solves the problem. Nothing speculative.**
- No features beyond what was asked.
- No abstractions for single-use code.
- No unrequested "flexibility" or "configurability".
- No error handling for impossible scenarios.
- If 200 lines can be 50, rewrite it.

## 3. Surgical Changes（精准修改）
**Touch only what you must. Clean up only your own mess.**
- Don't "improve" adjacent code, comments, or formatting; don't refactor things that aren't broken.
- Match existing code style even if you'd write it differently.
- Remove imports/variables/functions made unused by YOUR changes; mention unrelated dead code without deleting it unless asked.
- Every changed line must trace directly to the user's request.

## 4. Goal-Driven Execution（目标驱动执行）
**Define success criteria. Loop until verified.**
- Transform imperative tasks into verifiable goals (e.g., reproduce bug with a test first, then make tests pass).
- For multi-step tasks, state a brief `Step → verify` plan and verify before claiming completion.
