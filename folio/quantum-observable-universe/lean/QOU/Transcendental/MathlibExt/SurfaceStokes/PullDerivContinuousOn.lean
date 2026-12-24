import QOU.Transcendental.MathlibExt.SurfaceStokes.PullDeriv

/-!
# The derivatives of the pulled back connection are continuous

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 continuousOn_pull'
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

open LieValuedForms

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {α : OneForm E A} {σ : ℝ × ℝ → E} {D : Set E} {O : Set (ℝ × ℝ)}

theorem continuousOn_pull' {S : Set (ℝ × ℝ)} (hD : IsOpen D) (hO : IsOpen O) (hS : S ⊆ O)
    (hα : ContDiffOn ℝ 1 α D) (hσ : ContDiffOn ℝ 2 σ O) (hm : MapsTo σ S D) (u v : ℝ × ℝ) :
    ContinuousOn (fun p : ℝ × ℝ => pull' α σ u v p.1 p.2) S := by
  let T : (E [⋀^Fin 1]→L[ℝ] A) →L[ℝ] E →L[ℝ] A :=
    (ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ) (E := E) (F := A)
      (0 : Fin 1)).symm.toContinuousLinearEquiv.toContinuousLinearMap
  have hσc := hσ.continuousOn.mono hS
  have h1 := T.continuous.comp_continuousOn (hα.continuousOn.comp hσc hm)
  have h2 := ((hσ.continuousOn_fderiv_of_isOpen hO (by norm_num)).mono hS)
  have h3 := (((hσ.fderiv_of_isOpen (m := 1) hO (by norm_num)).continuousOn_fderiv_of_isOpen hO
    (by norm_num)).mono hS)
  have h4 := (hα.continuousOn_fderiv_of_isOpen hD (by norm_num)).comp hσc hm
  exact ((T.continuous.comp_continuousOn (h4.clm_apply (h2.clm_apply continuousOn_const))).clm_apply
    (h2.clm_apply continuousOn_const)).add
    (h1.clm_apply ((h3.clm_apply continuousOn_const).clm_apply continuousOn_const))

end SurfaceStokes
