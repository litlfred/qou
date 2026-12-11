/-
  The algebraic skeleton of the Dimofte-Garoufalidis 1-loop invariant.

  WHAT THIS IS FOR.  The multi-cusp extension of the DG 1-loop invariant was
  derived numerically in `computations/one_loop_torsion.py` and validated in
  `computations/probes/one_loop_multicusp_derivation_probe.py`
  (audit: `docs/audits/2026-08-07-one-loop-multicusp-derivation.md`).  Most of
  that evidence is measurement — triangulation invariance over randomised
  triangulations, the change-of-curve law against SnapPy's cusp shapes.  But
  three of the load-bearing steps are not measurements at all; they are algebra
  that was ASSERTED in prose.  They are proved here.

  1. `zeta_sum_eq_zero` — `ζ + ζ' + ζ'' = 0`.

  2. `edge_rows_sum_zero` — if every column of the edge matrices sums to `2`,
     the specialised edge rows sum to zero.  **No hypothesis about the number
     of cusps appears anywhere in the statement or the proof.**  That is the
     whole point: PR #4708 asserted that the column-sum identity is specific to
     one cusp and that this blocked the extension.  The identity was then
     measured to hold at every cusp number, and this theorem shows the step it
     feeds is likewise cusp-free.

  3. `det_basis_change` and friends — changing the integral basis of the row
     lattice multiplies the determinant by the determinant of the change of
     basis.  Unimodular changes therefore leave it fixed up to sign (so the
     invariant is well defined once the edge rows are a lattice BASIS), while
     rows generating a sublattice of index `k` scale it by `k`.  That is the
     failure mode a greedy independent SUBSET exhibits, with `k = 2` observed.

  4. `percusp_factor_absorbs` — the per-cusp factor `2^{(c-1)/2}` is exactly
     cancelled by the `2^c` between the superseded determinant and the DG
     invariant, FOR EVERY `c`.  This is the one claim in
     `docs/audits/2026-08-08-per-cusp-factor-dissolves.md` that is a theorem
     rather than a measurement: it says the two laws are indistinguishable on
     any data where `|τ_old| = 2^c |τ|` holds, which is why fitting the factor
     on such data confirmed nothing.

  WHAT THIS IS NOT.  Nothing here proves that the multi-cusp construction
  computes the adjoint torsion, or that it is a topological invariant.  Those
  remain numerical (and, at `c = 1`, a theorem of Garoufalidis-Yoon for
  two-bridge knots).  The shapes are free complex numbers here; no gluing
  equation is imposed.  What is formalised is the algebra those arguments run
  on, and in particular that steps 2 and 4 are cusp-number-free.

  -- Ref: [dimofte-garoufalidis-2013] arXiv:1202.6268, Defns. 1.1–1.2, Thms. 1.3–1.4, Conj. 1.8, §1.9, Defn. 2.1, §2.2
  -- Ref: [neumann-zagier1985] Volumes of hyperbolic three-manifolds, Topology 24 (1985), 307–332, §§2–4
  -- Ref: [porti2015] §5.1, prop:change (change-of-curve law: the ratio of the
  --      torsions for two peripheral curves is ± the Jacobian of the change of
  --      local parameter; the cusp-shape form at the holonomy is the corollary
  --      that follows it)
-/
import QOU.Core.EdgeRowsSatisfiable
import QOU.Core.OneLoopEdgeLatticeAlgebra
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import QOU.Core.LatticeBasisChange

open scoped BigOperators

namespace QOU.OneLoopEdgeLattice

/-! ### The per-cusp factor is a reparametrization -/

/-- **The per-cusp factor `2^{(c-1)/2}` cancels identically.**

If the superseded determinant satisfies `|τ_old| = 2^c |τ|` — which holds on the
default triangulations of `4_1`, `L5a1` and `L6a4`, the three cases the factor
was fitted to — then

  `2^{(c-1)/2} · |τ_old|^{-1/2}  =  2^{-1/2} · |τ|^{-1/2}`

for **every** `c`.  So the law carrying a per-cusp factor and the law carrying
none are the same function on such data, and agreement at `c = 1, 2, 3`
distinguishes nothing.  This is the precise sense in which the "standard
per-cusp Gaussian-integration factor" was a reparametrization: it is exactly the
`c`-dependence needed to undo the `2^c`.

Stated for real `c` and any `t > 0`; the geometric content is `t = |τ|`. -/
theorem percusp_factor_absorbs {t c : ℝ} (ht : 0 < t) :
    (2 : ℝ) ^ ((c - 1) / 2) * ((2 : ℝ) ^ c * t) ^ (-(1 : ℝ) / 2)
      = (2 : ℝ) ^ (-(1 : ℝ) / 2) * t ^ (-(1 : ℝ) / 2) := by
  have h2 : (0 : ℝ) < 2 := by norm_num
  have hpc : (0 : ℝ) < (2 : ℝ) ^ c := Real.rpow_pos_of_pos h2 c
  have hx : (c - 1) / 2 + c * (-(1 : ℝ) / 2) = -(1 : ℝ) / 2 := by ring
  rw [Real.mul_rpow hpc.le ht.le, ← Real.rpow_mul h2.le, ← mul_assoc,
    ← Real.rpow_add h2, hx]

/-- The converse reading, which is what the measurement actually reports: with
the corrected invariant the constant is `2^{-1/2}` with no `c` in it, and the
`c = 1` calibration therefore determines every other cusp number. -/
theorem percusp_free_law {t c : ℝ} (ht : 0 < t) :
    (2 : ℝ) ^ (-(1 : ℝ) / 2) * t ^ (-(1 : ℝ) / 2)
      = (2 : ℝ) ^ ((c - 1) / 2) * ((2 : ℝ) ^ c * t) ^ (-(1 : ℝ) / 2) :=
  (percusp_factor_absorbs ht).symm

end QOU.OneLoopEdgeLattice
