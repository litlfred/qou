import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingLinear.DetColMap

/-!
# Gauss's linking integral under a linear map: `gaussInt_path`

One step towards `gaussInt_linear`; see `LinkingLinear.lean`.

Archimedean step: T2 gaussInt_linear linking integral under linear maps
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {a b : ℝ} {γ η : ℝ → E3} (hγ : ClosedCurve a γ) (hη : ClosedCurve b η)
  (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t)
include hγ hη hd

/-- Gauss's linking integral is constant along a path of invertible linear maps. -/
lemma gaussInt_path {A : ℝ → E3 →ₗ[ℝ] E3} (hA : Continuous fun p : ℝ × E3 => A p.1 p.2)
    (h0 : ∀ τ ∈ Icc (0 : ℝ) 1, LinearMap.det (A τ) ≠ 0) :
    gaussInt a b (fun s => A 0 (γ s)) (fun s => A 0 (η s)) =
      gaussInt a b (fun s => A 1 (γ s)) (fun s => A 1 (η s)) := by
  refine gaussInt_deform (Γ := fun τ s => A τ (γ s)) (H := fun τ s => A τ (η s)) ?_ ?_
    (fun τ _ => closedCurve_linear hγ _) (fun τ _ => closedCurve_linear hη _)
    fun τ hτ s hs t ht => (injective_of_det (h0 τ hτ)).ne (hd s hs t ht)
  · exact hA.comp_continuousOn (continuousOn_fst.prodMk
      (hγ.cont.comp continuousOn_snd fun p hp => hp.2))
  · exact hA.comp_continuousOn (continuousOn_fst.prodMk
      (hη.cont.comp continuousOn_snd fun p hp => hp.2))

end

end MathlibExt.KhesinClosed
