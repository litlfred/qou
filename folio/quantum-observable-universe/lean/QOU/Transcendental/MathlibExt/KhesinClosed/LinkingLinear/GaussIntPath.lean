import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingLinear.MulVecNe

/-!
# Gauss's linking integral under a linear map: `gaussInt_path`

One step towards `Gauss's`; see `LinkingLinear.lean`.

Archimedean step: T2 gaussInt_path
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real Matrix
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {a b : ℝ} {γ η : ℝ → E3} (hγ : ClosedCurve a γ) (hη : ClosedCurve b η)
  (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t)
include hγ hη hd

/-- Gauss's linking integral is constant along a path of invertible matrices. -/
lemma gaussInt_path {A : ℝ → Matrix (Fin 3) (Fin 3) ℝ} (hA : Continuous A)
    (h0 : ∀ τ ∈ Icc (0 : ℝ) 1, (A τ).det ≠ 0) :
    gaussInt a b (fun s => A 0 *ᵥ γ s) (fun s => A 0 *ᵥ η s) =
      gaussInt a b (fun s => A 1 *ᵥ γ s) (fun s => A 1 *ᵥ η s) := by
  refine gaussInt_deform (Γ := fun τ s => A τ *ᵥ γ s) (H := fun τ s => A τ *ᵥ η s) ?_ ?_
    (fun τ _ => closedCurve_mulVec hγ _) (fun τ _ => closedCurve_mulVec hη _)
    fun τ hτ s hs t ht => mulVec_ne (h0 τ hτ) (hd s hs t ht)
  · have h1 : Continuous fun p : ℝ × E3 => A p.1 *ᵥ p.2 := by fun_prop
    exact h1.comp_continuousOn (continuousOn_fst.prodMk
      (hγ.cont.comp continuousOn_snd fun p hp => hp.2))
  · have h1 : Continuous fun p : ℝ × E3 => A p.1 *ᵥ p.2 := by fun_prop
    exact h1.comp_continuousOn (continuousOn_fst.prodMk
      (hη.cont.comp continuousOn_snd fun p hp => hp.2))

end

end MathlibExt.KhesinClosed
