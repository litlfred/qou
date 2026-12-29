/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasDerivAtInftyShape
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormEqOneOfNear
import QOU.Transcendental.MathlibExt.ColemanPolylog.Region

/-!
# The differential equation of the glued functions

Archimedean step: T3 `IsGlued.deriv`

Every region is open, and the equation holds in each of them.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

variable (p) in
include hp in
/-- The glued functions satisfy `z Li_{n+1}' = Li_n` for `z ≠ 0, 1`. -/
theorem IsGlued.deriv {S L g Li : ℕ → K → K} (hS₀ : IsPolylogSeries S)
    (hLi : IsGlued S log L g Li) (hl : IsLogBranch log)
    (hL : ∀ n z, ‖z‖ = 1 → ‖1 - z‖ = 1 → HasDerivAt (L (n + 1)) (L n z / z) z)
    (hg0 : g 0 = 0)
    (hg : ∀ m x, x ≠ 0 → ‖x‖ < 1 →
      HasDerivAt (oneShape log (m + 1) (g (m + 1))) (oneShape log m (g m) x / (1 + x)) x)
    (n : ℕ) {z : K} (h0 : z ≠ 0) (hz1 : z ≠ 1) :
    HasDerivAt (Li (n + 1)) (Li n z / z) z := by
  have hnhds : ∀ᶠ w in 𝓝 z, ‖w - z‖ < ‖z‖ ∧ ‖w - z‖ < 1 ∧ w ≠ 1 := by
    have h1 := Metric.ball_mem_nhds z (norm_pos_iff.2 h0)
    have h2 := Metric.ball_mem_nhds z (one_pos : (0 : ℝ) < 1)
    filter_upwards [h1, h2, isOpen_ne.mem_nhds hz1] with w h1 h2 h3
    exact ⟨by simpa [dist_eq_norm] using h1, by simpa [dist_eq_norm] using h2, h3⟩
  rcases region z with h | h | h | h
  · rw [hLi.zero n _ h]
    refine (hS₀.hasDerivAt p n h0 h).congr_of_eventuallyEq ?_
    filter_upwards [hnhds] with w hw
    exact hLi.zero _ _ (by rwa [norm_eq_of_sub_lt hw.1])
  · rw [hLi.infty n _ h]
    refine (hasDerivAt_inftyShape p hS₀ hl n h).congr_of_eventuallyEq ?_
    filter_upwards [hnhds] with w hw
    exact hLi.infty _ _ (by rwa [norm_eq_of_sub_lt hw.1])
  · have hx0 : z - 1 ≠ 0 := sub_ne_zero.2 hz1
    have hx : ‖z - 1‖ < 1 := by rw [norm_sub_rev]; exact h.2
    have key : HasDerivAt (oneShape log n (g n)) (Li n z / z) (z - 1) := by
      cases n with
      | zero =>
        rw [hLi.one_zero _ hz1 h.2, hg0]
        have h1 := ((HasDerivAt.comp (h₂ := log) (h := fun x : K => -x) (z - 1)
          (hl.hasDerivAt p (neg_ne_zero.2 hx0)) (hasDerivAt_neg (z - 1))).neg)
        have e : z / (1 - z) / z = -((-(z - 1))⁻¹ * -1) := by
          have : 1 - z ≠ 0 := sub_ne_zero.2 (Ne.symm hz1)
          rw [neg_sub]; field_simp
        rw [e]
        refine h1.congr_of_eventuallyEq (Eventually.of_forall fun x => ?_)
        simp [oneShape]
      | succ m =>
        rw [hLi.one_succ m _ hz1 h.2]
        simpa using hg m (z - 1) hx0 hx
    have h2 := HasDerivAt.comp (h₂ := oneShape log n (g n)) (h := fun z : K => z - 1) z key
      ((hasDerivAt_id z).sub_const 1)
    rw [mul_one] at h2
    refine h2.congr_of_eventuallyEq ?_
    filter_upwards [hnhds] with w hw
    refine hLi.one_succ n _ hw.2.2 ?_
    have e : 1 - w = (1 - z) + (z - w) := by ring
    rw [e]
    exact (IsUltrametricDist.norm_add_le_max _ _).trans_lt
      (max_lt h.2 (by rw [norm_sub_rev]; exact hw.2.1))
  · rw [hLi.unit n _ h.1 h.2]
    refine (hL n z h.1 h.2).congr_of_eventuallyEq ?_
    filter_upwards [hnhds] with w hw
    refine hLi.unit _ _ (by rw [norm_eq_of_sub_lt hw.1, h.1]) ?_
    refine norm_eq_one_of_near ?_ h.2
    have e : 1 - w - (1 - z) = -(w - z) := by ring
    rw [e, norm_neg]; exact hw.2.1

end MathlibExt.ColemanPolylog
