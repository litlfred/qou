import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange.ContinuousFderivApply

/-!
# Curves of smallest energy satisfy the geodesic equation: `fderiv_energy`

One step towards `euler_lagrange`; see `EulerLagrange.lean`.

Archimedean step: T3 fderiv_energy
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral
local notation "R3" => (Fin 3 → ℝ)

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {g : E → E →L[ℝ] E →L[ℝ] ℝ}

/-- The derivative of the energy density. -/
lemma fderiv_energy (hg : ContDiff ℝ 2 g) (hs : ∀ x v w, g x v w = g x w v) (x v y z : E) :
    fderiv ℝ (fun p : E × E => g p.1 p.2 p.2) (x, v) (y, z) =
      fderiv ℝ g x y v v + 2 * g x v z := by
  have h1 : HasFDerivAt (fun p : E × E => g p.1) ((fderiv ℝ g x).comp
      (ContinuousLinearMap.fst ℝ E E)) (x, v) :=
    HasFDerivAt.comp (f := Prod.fst) (x, v) (hg.differentiable (by norm_num) x).hasFDerivAt
      hasFDerivAt_fst
  have h2 := (h1.clm_apply hasFDerivAt_snd).clm_apply (hasFDerivAt_snd (𝕜 := ℝ) (E := E))
  rw [h2.fderiv]
  simp [hs x z v]
  ring

end general

end MathlibExt.KhesinClosed
