---
$schema: folio-memory/v1
id: simp-matrix-mul-apply-on-a-product-of-literals-yields-matrix-vecmul-ju
label: trap
summary: "`simp [Matrix.mul_apply]` on a product of `!![..]` literals yields `Matrix.vecMul` junk"
createdAt: 2026-11-29
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Evidence: `QOU/Confinement/PhotonPairPolygon.lean`, first version. `simp` rewrote `!![a,b;c,d] * M`
with `cons_mul` into `vecMul ![a,b] M 0` before `mul_apply` fired, and the goals stayed unsolved.
**Fix:** `rw [defs, Matrix.mul_fin_two, Matrix.one_fin_two]` first, then
`ext i j; fin_cases i <;> fin_cases j <;> simp <;> field_simp <;> ring`. Prove an explicit-entries
lemma (`V_eq`) once and derive the algebraic corollaries (cubic, inverse, `qNormal²`) from the
quadratic relation with `rw` + `module`, not by expanding entries again. Whole file: 7.6 s wall.
Central scalars in a noncommutative `[Ring S] [Algebra R S]`: rewrite `algebraMap r * Y` to
`r • Y` (`Algebra.algebraMap_eq_smul_one`, `← Algebra.smul_def`) and close with `module`;
`simp [Algebra.left_comm]` hits maxRecDepth. `rw [pow_two]` with no argument rewrites `h ^ 2` (a
scalar) before `V ^ 2`, so pass the base explicitly (`pow_two (V q)`).

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
