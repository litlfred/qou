/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SwapInvariance.BaseUnif

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `LineRegularTwo.eventually`

The state integral extends across the positive real axis at the base points.

Archimedean step: T3 `LineRegularTwo.eventually`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem LineRegularTwo.eventually {d₀ : ℂ} {p₀ : StateParam ι} (h : LineRegularTwo d₀ p₀) (hτ0 : p₀.2 ≠ 0) : ∀ᶠ q : ℂ × StateParam ι in 𝓝 (d₀, p₀), LineRegularTwo q.1 q.2 := by
  have hcj : Continuous (starRingEnd ℂ) := continuous_conj
  have c2 : ContinuousAt (fun q : ℂ × StateParam ι => q.1.im) (d₀, p₀) := by fun_prop
  have c3 : ContinuousAt (fun q : ℂ × StateParam ι => (q.1 / q.2.2).im) (d₀, p₀) :=
    continuous_im.continuousAt.comp (ContinuousAt.div (by fun_prop) (by fun_prop) hτ0)
  have c4 : ContinuousAt (fun q : ℂ × StateParam ι => (q.1 * q.2.1.1 / q.2.2).im) (d₀, p₀) :=
    continuous_im.continuousAt.comp (ContinuousAt.div (by fun_prop) (by fun_prop) hτ0)
  have c5 : ContinuousAt (fun q : ℂ × StateParam ι => (q.1 * (q.2.1.1 + ∑ i, (q.2.1.2.1 i - q.2.1.2.2 i)) / q.2.2).im) (d₀, p₀) :=
    continuous_im.continuousAt.comp (ContinuousAt.div (by fun_prop) (by fun_prop) hτ0)
  have c6 : ∀ i, ContinuousAt (fun q : ℂ × StateParam ι => (q.1 * (starRingEnd ℂ) (q.2.1.2.1 i)).im) (d₀, p₀) := fun i => by fun_prop
  have c7 : ∀ i, ContinuousAt (fun q : ℂ × StateParam ι => (q.1 * (starRingEnd ℂ) (1 + q.2.2)).im - (q.1 * (starRingEnd ℂ) (q.2.1.2.2 i)).im) (d₀, p₀) :=
    fun i => by fun_prop
  filter_upwards [c2.eventually (lt_mem_nhds h.d1), c3.eventually (lt_mem_nhds h.d2),
    c4.eventually (lt_mem_nhds h.z_pos), c5.eventually (gt_mem_nhds h.w_neg), eventually_all.2 fun i => (c6 i).eventually (lt_mem_nhds (h.left i)),
    eventually_all.2 fun i => (c7 i).eventually (lt_mem_nhds (sub_pos.2 (h.right i)))] with q h2 h3 h4 h5 h6 h7
  exact ⟨h2, h3, h4, h5, h6, fun i => sub_pos.1 (h7 i)⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
