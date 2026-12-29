import QOU.Transcendental.QCalculus.FigureEightResurgence.StateConj
import QOU.Transcendental.QCalculus.FigureEightResurgence.SectorDefs
import Mathlib.Analysis.Calculus.Deriv.Star
import Mathlib.Analysis.Complex.Convex

/-!
# Analyticity and conjugation

One step of the chain in `FigureEightResurgence.lean`.

Both sides are analytic in `b` and agree for real `b`.

Archimedean step: T3 state_analytic
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The two normalised integrals are analytic for `Re b > 0`, and the first commutes with conjugation. -/
theorem state_analytic {G : ℂ → ℂ → ℂ} (hG : IsState G) {b : ℂ} (hb : 0 < b.re) :
    AnalyticAt ℂ (J0 G) b ∧ AnalyticAt ℂ (Jm G) b ∧ J0 G ((starRingEnd ℂ) b) = (starRingEnd ℂ) (J0 G b) := by
  let S : Set ℂ := {b | 0 < b.re}
  have oS : IsOpen S := isOpen_lt continuous_const continuous_re
  have nz : ∀ b ∈ S, b ≠ 0 := fun b hb h => by
    have h1 : 0 < b.re := hb
    rw [h] at h1; simp at h1
  have an : ∀ b ∈ S, AnalyticAt ℂ nrm b := by
    intro b hb
    have h1 : AnalyticAt ℂ (fun b : ℂ => (b ^ 2 + b⁻¹ ^ 2 + 3) / 6) b :=
      (((analyticAt_id.pow 2).add ((analyticAt_inv (nz b hb)).pow 2)).add analyticAt_const).div analyticAt_const
        (by norm_num)
    exact ((analyticAt_const.mul h1).neg).cexp
  have a0 : ∀ b ∈ S, AnalyticAt ℂ (J0 G) b := fun b hb => (an b hb).mul
    (AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => G p.1 p.2) (f := fun b : ℂ => (0, b)) (hG.ana _ _ hb)
      (analyticAt_const.prod analyticAt_id))
  have a1 : ∀ b ∈ S, AnalyticAt ℂ (Jm G) b := fun b hb => (an b hb).mul
    (AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => G p.1 p.2) (f := fun b : ℂ => (-b⁻¹, b)) (hG.ana _ _ hb)
      ((analyticAt_inv (nz b hb)).neg.prod analyticAt_id))
  refine ⟨a0 b hb, a1 b hb, ?_⟩
  have d2 : AnalyticOnNhd ℂ (fun b => (starRingEnd ℂ) (J0 G ((starRingEnd ℂ) b))) S := by
    refine DifferentiableOn.analyticOnNhd (fun z hz => ?_) oS
    have hz' : (starRingEnd ℂ) z ∈ S := by
      have : 0 < z.re := hz
      change 0 < ((starRingEnd ℂ) z).re
      rwa [conj_re]
    have := (a0 _ hz').differentiableAt.conj_conj
    rw [conj_conj] at this
    exact this.differentiableWithinAt
  have fr : ∃ᶠ z in 𝓝[≠] (1 : ℂ), (starRingEnd ℂ) (J0 G ((starRingEnd ℂ) z)) = J0 G z := by
    have t : Tendsto (fun x : ℝ => (x : ℂ)) (𝓝[≠] 1) (𝓝[≠] (1 : ℂ)) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · have := continuous_ofReal.tendsto (1 : ℝ)
        rw [ofReal_one] at this
        exact this.mono_left nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin] with x hx h
        exact hx (ofReal_injective (by simpa using h))
    refine t.frequently (Eventually.frequently ?_)
    filter_upwards [mem_nhdsWithin_of_mem_nhds (lt_mem_nhds (zero_lt_one : (0 : ℝ) < 1))] with x hx
    have := state_conj hG hx 0
    rw [map_zero, neg_zero] at this
    rw [conj_ofReal]; exact this
  have key := AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq d2 a0 (convex_halfSpace_re_gt 0).isPreconnected
    (show (1 : ℂ) ∈ S by simp [S]) fr hb
  simp only at key
  rw [← key, conj_conj]

end QOU.QCalculus.FigureEightResurgence
