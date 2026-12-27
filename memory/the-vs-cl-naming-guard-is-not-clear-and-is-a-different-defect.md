---
$schema: folio-memory/v1
id: the-vs-cl-naming-guard-is-not-clear-and-is-a-different-defect
label: trap
summary: "the `Λ` vs `Cl₂` naming guard is NOT clear, and is a different defect"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
references:
  - kind: agent
    id: convention-auditor
---
`Λ(θ) = Cl₂(2θ)/2`. One regular ideal tetrahedron is `Cl₂(π/3) ≈ 1.01494`;
the figure-eight complement is `Vol(4₁) = 2·Cl₂(π/3) = 6Λ(π/3) ≈ 2.0299`.
`2Λ(π/3) ≈ 0.6766` and `3·Cl₂(π/3) ≈ 3.0448` are **both wrong** — each keeps
one function's coefficient with the other's name.

The 2026-08-10 drain swept `content/` only; re-measured 2026-08-15, **54 sites
across 35 files** remained (5 `content/`, 28 `computations/`, 21 `docs/`; 0 in
`.lean`/`.ts`). Bean `qou-zdz5`. Most survivors compute the RIGHT value under
the WRONG name — `VOL41 = 2*mp.clsin(2, mp.pi/3)` is 2.0299 ✓ annotated
`# Vol(4₁) = 2Λ(π/3)` ✗ — so **a grep for the bad name does not imply a bad
number**; check the arithmetic beside it before "fixing" a value. And do not
borrow this guard's "0 in `.lean`" as a convention-C all-clear: the two were
conflated once, by shape rather than subject.

_Converted 2026-12-27 from `.claude/agent-memory/convention-auditor/MEMORY.md` (owner card "Traps and stable facts only")._
