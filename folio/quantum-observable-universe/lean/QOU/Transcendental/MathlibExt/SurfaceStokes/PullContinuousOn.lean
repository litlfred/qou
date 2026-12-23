import QOU.Transcendental.MathlibExt.SurfaceStokes.PullDeriv

/-!
# The pulled back connection is continuous

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 continuousOn_pull
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

open LieValuedForms

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {α : OneForm E A} {σ : ℝ × ℝ → E} {D : Set E} {O : Set (ℝ × ℝ)}

theorem continuousOn_pull {S : Set (ℝ × ℝ)} (hO : IsOpen O) (hS : S ⊆ O) (hα : ContDiffOn ℝ 1 α D)
    (hσ : ContDiffOn ℝ 2 σ O) (hm : MapsTo σ S D) (u : ℝ × ℝ) :
    ContinuousOn (fun p : ℝ × ℝ => pull α σ u p.1 p.2) S := by
  let T : (E [⋀^Fin 1]→L[ℝ] A) →L[ℝ] E →L[ℝ] A :=
    (ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ) (E := E) (F := A)
      (0 : Fin 1)).symm.toContinuousLinearEquiv.toContinuousLinearMap
  have h1 := T.continuous.comp_continuousOn (hα.continuousOn.comp (hσ.continuousOn.mono hS) hm)
  have h2 := ((hσ.continuousOn_fderiv_of_isOpen hO (by norm_num)).mono hS).clm_apply
    (continuousOn_const (c := u))
  exact h1.clm_apply h2

end SurfaceStokes
