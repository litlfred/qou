/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RegularLines.LineRegularUnif

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `LineRegular.eventually`

The state integral is analytic in all parameters.

Archimedean step: T3 `LineRegular.eventually`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι]

/-- the state integral along the line of direction `d` through `0` -/
noncomputable def lineIntegral (d : ℂ) (p : StateParam ι) : ℂ := stateLine 0 d p.1.1 p.1.2.1 p.1.2.2 p.2

theorem LineRegular.eventually {d₀ : ℂ} {p₀ : StateParam ι} (h : LineRegular d₀ p₀) : ∀ᶠ q : ℂ × StateParam ι in 𝓝 (d₀, p₀), LineRegular q.1 q.2 := by
  have hτ0 : p₀.2 ≠ 0 := by intro h0; have := h.im_pos; rw [h0] at this; simp at this
  have hcj : Continuous (starRingEnd ℂ) := continuous_conj
  have c1 : ContinuousAt (fun q : ℂ × StateParam ι => q.2.2.im) (d₀, p₀) := by fun_prop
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
  filter_upwards [c1.eventually (lt_mem_nhds h.im_pos), c2.eventually (lt_mem_nhds h.d1), c3.eventually (lt_mem_nhds h.d2),
    c4.eventually (lt_mem_nhds h.z_pos), c5.eventually (gt_mem_nhds h.w_neg), eventually_all.2 fun i => (c6 i).eventually (lt_mem_nhds (h.left i)),
    eventually_all.2 fun i => (c7 i).eventually (lt_mem_nhds (sub_pos.2 (h.right i)))] with q h1 h2 h3 h4 h5 h6 h7
  exact ⟨h1, h2, h3, h4, h5, h6, fun i => sub_pos.1 (h7 i)⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
