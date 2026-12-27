---
$schema: folio-memory/v1
id: two-ways-a-content-grep-lies-about-coverage
label: trap
summary: "two ways a `content/` grep lies about coverage"
createdAt: 2026-09-04
processes:
  - Process_QouEvidenceGatheringAndProvenance
references:
  - kind: agent
    id: corpus-grepper
---
**1. Vendored Mathlib sits UNDER `content/`.** `folio/quantum-observable-universe/lean/.lake/packages/mathlib/`.
A `find content` list is 20,472 files; excluding `/.lake/` it is **12,427** — every
naive `content/` count inflated ~65 %, and `hyperbolic metric` / `uniformizer` /
`Poincare` return Mathlib docstrings as corpus hits. **Filter `/\.lake/` first.**

**2. `Fuchsian` here is an ODE homonym.** All six `content/` hits are the Fuchsian
**singular point** of the C1 difference equation (`C1FuchsianExponents.lean`,
indicial `c₀² + (q−1)c₀ + (q−1) = 0`). **None is a discrete subgroup of `PSL₂(ℝ)`** —
so the count measures irregular-singularity work, not uniformisation. Same family
as `sasaki`-the-surname: check what hits ARE before reading a count as coverage.

_Converted 2026-12-27 from `.claude/agent-memory/corpus-grepper/MEMORY.md` (owner card "Traps and stable facts only")._
