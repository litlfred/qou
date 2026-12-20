import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.RhoRhoMemD

/-!
# `KZHalfMonodromy`, step 10 of 11: `isKZSolOn_pullback`

Split from `QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy`. Names and namespaces are unchanged.

Archimedean step: `isKZSolOn_pullback`
-/

set_option autoImplicit false

namespace QOU.KZ.KZHalfMonodromy
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

/-- `G₁^{CA}(1/(1−z))`, pulled back twice along `ρ`, solves `KZ(A, B)` on `T`. -/
theorem isKZSolOn_pullback (A B : R) (H : ℕ → R) (h0 : H 0 = 1)
    (hH : IsFormalGauge (kzM0 A (-A - B)) H) :
    IsKZSolOn A B (fun z => G₁ A H (rho (rho z))) T := by
  intro z hz
  have him := hz.1.1
  have hz0 := ne_zero_of_im_pos him
  have hz1 := ne_one_of_im_pos him
  have h1 := isKZSolOn_G₁ (-A - B) A H h0 hH _ (rho_rho_mem_D₁ hz)
  have h2 := hasDerivAt_comp_rho (rho_ne_zero hz1) (rho_ne_one z hz0.isUnit) h1
  have h3 := hasDerivAt_comp_rho (G := fun u => G₁ A H (rho u)) hz0 hz1 h2
  have e1 : -(-(-A - B) - A) - (-A - B) = A := by abel
  have e2 : -(-A - B) - A = B := by abel
  rw [e1, e2] at h3
  exact h3

end QOU.KZ.KZHalfMonodromy
