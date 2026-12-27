---
$schema: folio-memory/v1
id: the-detectors-and-what-each-can-and-cannot-see
label: stable
summary: "the detectors, and what each can and cannot see"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
references:
  - kind: agent
    id: convention-auditor
---
| script | sees | blind to |
|---|---|---|
| `scripts/convention-c-producer-audit.py` | `.py` **shapes** — assignment targets and (since 2026-08-16) return forms | `.lean` entirely (four `rglob("*.py")` walks, no Lean path); sqrt-variable spellings |
| `scripts/convention-c-value-audit.py` | `.py` **values** — evaluates each binding at two sample points | nothing shape-based, but it is per-binding |
| `scripts/lean-markov-convention-audit.py` | `.lean` defs, C vs D, actionable vs deliberate | non-Lean |

**Quote `defs`, not total sites** for the Lean audit: a `q³/(q²+1)` inside a
proof *mentions* a convention; one inside a `def` body *defines* it.
Conflating them inflates the count several-fold (150 sites vs 14 defs).

_Converted 2026-12-27 from `.claude/agent-memory/convention-auditor/MEMORY.md` (owner card "Traps and stable facts only")._
