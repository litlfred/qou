import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HasDerivAtCompRho

/-!
# `KZHalfMonodromy`, step 8 of 11: `norm_neg_div_lt_one`

Split from `QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy`. Names and namespaces are unchanged.

Archimedean step: `norm_neg_div_lt_one`
-/

set_option autoImplicit false

namespace QOU.KZ.KZHalfMonodromy
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

theorem norm_neg_div_lt_one {z : ℂ} (hz : z.re < 1 / 2) : ‖-z / (1 - z)‖ < 1 := by
  have h1 : 0 < ‖1 - z‖ := norm_pos_iff.mpr fun h => by
    have : z = 1 := by linear_combination -h
    simp [this] at hz; norm_num at hz
  rw [norm_div, norm_neg, div_lt_one h1, ← sq_lt_sq₀ (norm_nonneg _) (norm_nonneg _),
    Complex.sq_norm, Complex.sq_norm, Complex.normSq_apply, Complex.normSq_apply]
  simp; nlinarith

end QOU.KZ.KZHalfMonodromy
