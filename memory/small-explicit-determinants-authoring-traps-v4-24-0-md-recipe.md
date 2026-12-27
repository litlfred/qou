---
$schema: folio-memory/v1
id: small-explicit-determinants-authoring-traps-v4-24-0-md-recipe
label: stable
summary: "small explicit determinants → `authoring-traps-v4-24-0.md` §Recipe"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
`QOU.Shared.DetFin` has `Matrix.det_fin_four/five/six` (sorry-free, generic).
`rw [Matrix.det_fin_five]; simp only […, Fin.reduceCastSucc, <table def>];
field_simp; ring` closed a 5×5 rational-entry determinant in 14 s wall
(2026-09-03, `GramQuotientDetD.lean`). The core dsimproc `Fin.reduceCastSucc`
reduces `castSucc` numerals — no `fin_cases` needed. `sympy` is absent;
`pip install --user` works. Validate a tactic route on a stand-in scratch
against Mathlib-only oleans while the real import cone rebuilds.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-stable.md` (owner card "Traps and stable facts only")._
