import QOU.Transcendental.QCalculus.FiveTwoResurgence.StateConj
import QOU.Transcendental.QCalculus.FiveTwoResurgence.HalfRules
import Mathlib.Analysis.Convex.Topology
import Mathlib.Analysis.LocallyConvex.WithSeminorms

/-!
# Complex conjugation for all parameters

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 st_conj
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

/-- **The normalised integrals of `5₂` and of its mirror image at conjugate parameters are complex conjugate.** -/
theorem st_conj {A D : ℕ} (hAD : A + D = 3) (hA : A ≠ 0) (hD : D ≠ 0) {G G' : ℂ → ℂ → ℂ} (hG : IsPower A D G)
    (hG' : IsPower D A G') (m : ℤ) {b : ℂ} (hb : 0 < b.re) (hb1 : ‖b‖ < 1) :
    AnalyticAt ℂ (st G m) b ∧ st G m ((starRingEnd ℂ) b) = (starRingEnd ℂ) (st G' (-m) b) := by
  obtain ⟨S, hS⟩ : ∃ S : Set ℂ, S = {b | 0 < b.re} ∩ Metric.ball 0 1 := ⟨_, rfl⟩
  have mem : ∀ {b : ℂ}, b ∈ S ↔ 0 < b.re ∧ ‖b‖ < 1 := by intro b; rw [hS]; simp
  have ne : ∀ {b : ℂ}, 0 < b.re → b ≠ 0 := by rintro b h rfl; simp at h
  have ana : ∀ {A D : ℕ} {G : ℂ → ℂ → ℂ}, IsPower A D G → ∀ (m : ℤ), ∀ b ∈ S, AnalyticAt ℂ (st G m) b := by
    intro A D G hG m b h
    obtain ⟨h1, h2⟩ := mem.1 h
    exact (half_rules (ne h1)).1.mul (AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => G p.1 p.2) (f := fun b : ℂ => ((m : ℂ) * b⁻¹, b))
      (hG.ana _ _ h1 h2) ((analyticAt_const.mul (analyticAt_inv (ne h1))).prod analyticAt_id))
  refine ⟨ana hG m b (mem.2 ⟨hb, hb1⟩), ?_⟩
  have oS : IsOpen S := hS ▸ (isOpen_lt continuous_const continuous_re).inter Metric.isOpen_ball
  have cS : IsPreconnected S := hS ▸ ((convex_halfSpace_re_gt 0).inter (convex_ball 0 1)).isPreconnected
  have cj : ∀ b ∈ S, (starRingEnd ℂ) b ∈ S := fun b h => by
    rw [mem, conj_re, norm_conj]; exact mem.1 h
  have aC : AnalyticOnNhd ℂ (fun b => (starRingEnd ℂ) (st G m ((starRingEnd ℂ) b))) S := by
    refine DifferentiableOn.analyticOnNhd (fun b h => ?_) oS
    have := (ana hG m _ (cj b h)).differentiableAt.conj_conj
    rw [conj_conj] at this
    exact this.differentiableWithinAt
  -- both sides agree on the real segment
  have hh : (1 / 2 : ℂ) ∈ S := mem.2 (by norm_num)
  have freq : ∃ᶠ z in 𝓝[≠] (1 / 2 : ℂ), (starRingEnd ℂ) (st G m ((starRingEnd ℂ) z)) = st G' (-m) z := by
    have t : Tendsto (fun x : ℝ => (x : ℂ)) (𝓝[≠] (1 / 2)) (𝓝[≠] (1 / 2 : ℂ)) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · have := (continuous_ofReal.tendsto (1 / 2)).mono_left (nhdsWithin_le_nhds (s := {(1 / 2 : ℝ)}ᶜ))
        push_cast at this; exact this
      · filter_upwards [self_mem_nhdsWithin] with x hx h
        exact hx (by have : (x : ℂ) = ((1 / 2 : ℝ) : ℂ) := by push_cast; exact h
                     exact_mod_cast this)
    refine t.frequently (Eventually.frequently ?_)
    filter_upwards [mem_nhdsWithin_of_mem_nhds (Ioo_mem_nhds (by norm_num : (0 : ℝ) < 1 / 2) (by norm_num : (1 / 2 : ℝ) < 1))] with x hx
    have x0 : (x : ℂ) ≠ 0 := by exact_mod_cast hx.1.ne'
    obtain ⟨-, h2, h3, -⟩ := half_rules x0
    rw [conj_ofReal] at h3 ⊢
    rw [st, st, map_mul, state_conj hAD hA hD hG hG' hx.1 hx.2, ← h2, map_mul, map_inv₀, conj_ofReal, map_intCast]
    rw [show (-((m : ℂ) * (x : ℂ)⁻¹)) = ((-m : ℤ) : ℂ) * (x : ℂ)⁻¹ by push_cast; ring]
    linear_combination (half x * G' (((-m : ℤ) : ℂ) * (x : ℂ)⁻¹) x) * h3
  have key := aC.eqOn_of_preconnected_of_frequently_eq (ana hG' (-m)) cS hh freq (mem.2 ⟨hb, hb1⟩)
  rw [← key, conj_conj]

end QOU.QCalculus.FiveTwoResurgence
