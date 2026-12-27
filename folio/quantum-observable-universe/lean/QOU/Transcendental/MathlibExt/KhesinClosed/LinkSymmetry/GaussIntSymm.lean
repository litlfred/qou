import QOU.Transcendental.MathlibExt.KhesinClosed.LinkSums

/-!
# The linking number is symmetric: `gaussInt_symm`

One step towards `Link.symm`; see `LinkSymmetry.lean`.

Archimedean step: T2 gaussInt_symm
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

/-- Gauss's integral is symmetric. -/
lemma gaussInt_symm (a b : ℝ) (γ η : ℝ → R3) : gaussInt a b γ η = gaussInt b a η γ := by
  rw [gaussInt, gaussInt]
  have h1 : MeasurePreserving (Prod.swap : ℝ × ℝ → ℝ × ℝ) := Measure.measurePreserving_swap
  have h2 := h1.setIntegral_preimage_emb (MeasurableEquiv.prodComm.measurableEmbedding)
    (fun p => gauss (γ p.1) (η p.2) (deriv γ p.1) (deriv η p.2)) (Ioc 0 a ×ˢ Ioc 0 b)
  rw [← h2, preimage_swap_prod]
  refine setIntegral_congr_fun (measurableSet_Ioc.prod measurableSet_Ioc) fun p _ => ?_
  exact gauss_symm _ _ _ _

end MathlibExt.KhesinClosed
