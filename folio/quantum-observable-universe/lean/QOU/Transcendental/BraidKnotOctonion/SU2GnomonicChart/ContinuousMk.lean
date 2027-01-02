import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart.ImGlift

/-!
# The gnomonic chart of `S³ = SU(2)`, step 9 of 19: `continuous_mk`

The overview is in `QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.continuous_mk`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.DotCross

theorem continuous_mk {X : Type*} [TopologicalSpace X] {r : X → ℝ} {v : X → V3}
    (hr : Continuous r) (hv : Continuous v)
    (h : ∀ x, r x * r x + dotProduct (v x) (v x) = 1) :
    Continuous fun x => mk (r x) (v x) (h x) := by
  have hc : ∀ {a b : X → ℝ}, Continuous a → Continuous b →
      Continuous fun x => (⟨a x, b x⟩ : ℂ) := fun ha hb =>
    Complex.equivRealProdCLM.symm.continuous.comp (ha.prodMk hb)
  have hv' : ∀ i, Continuous fun x => v x i := fun i => (continuous_apply i).comp hv
  refine Continuous.subtype_mk (continuous_pi fun i => continuous_pi fun j => ?_) _
  fin_cases i <;> fin_cases j
  exacts [hc hr (hv' 0), hc (hv' 1) (hv' 2), hc (hv' 1).neg (hv' 2), hc hr (hv' 0).neg]

end QOU.Eightfold.ButruilleNK.SU2
