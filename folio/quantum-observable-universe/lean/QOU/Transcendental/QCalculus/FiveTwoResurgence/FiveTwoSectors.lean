import QOU.Transcendental.QCalculus.FiveTwoResurgence.JumpUp
import QOU.Transcendental.QCalculus.FiveTwoResurgence.JumpDown
import QOU.Transcendental.QCalculus.FiveTwoResurgence.JumpReal
import QOU.Transcendental.QCalculus.FiveTwoResurgence.LeftHalf
import QOU.Transcendental.QCalculus.FiveTwoResurgence.RightHalf
import QOU.Transcendental.MathlibExt.CauchyHeine.Defs

/-!
# The hypotheses of the general theorem

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 fiveTwo_sectors
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

/-- **The three functions of the mirror image satisfy the hypotheses of the general theorem**, with every rate `δ` that is smaller
than `−(s + Im e₀)`, at most `2` and at most `−2 Re e₀`. -/
theorem fiveTwo_sectors {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') {δ : ℝ}
    (δ0 : 0 < δ) (h1 : δ < -(thirdExpo c + (expo z).im)) (h2 : δ ≤ 2) (h3 : δ ≤ -(2 * (expo z).re)) :
    ∃ r₀ : ℝ, 0 < r₀ ∧ ∀ r : ℝ, 0 < r → r ≤ r₀ →
      Complex.CauchyHeine.Sectors r δ δ (lf G' 0 (expo z)) (secU G (expo z)) (secD G (expo z)) := by
  obtain ⟨hv, -⟩ := rates h
  obtain ⟨r₁, C₁, p1, q1, up⟩ := jump_up h hG hG' h1
  obtain ⟨r₂, C₂, p2, q2, dn⟩ := jump_down h hG hG' h2
  obtain ⟨C₃, re⟩ := jump_real h hG hG'
  obtain ⟨r₄, C₄, p4, q4, le⟩ := left_half h hG hG'
  obtain ⟨r₅, C₅, p5, q5, ri⟩ := right_half h hv hG hG'
  refine ⟨min (min r₁ r₂) (min r₄ r₅), by positivity, fun r r0 hr => ?_⟩
  have a1 : r ≤ r₁ := hr.trans ((min_le_left _ _).trans (min_le_left _ _))
  have a2 : r ≤ r₂ := hr.trans ((min_le_left _ _).trans (min_le_right _ _))
  have a4 : r ≤ r₄ := hr.trans ((min_le_right _ _).trans (min_le_left _ _))
  have a5 : r ≤ r₅ := hr.trans ((min_le_right _ _).trans (min_le_right _ _))
  exact
    { r_pos := r0
      A_pos := δ0
      a_pos := δ0
      diffL := fun τ h0 hn hr => (lf_conj (by norm_num) one_ne_zero two_ne_zero hG' hG 0 (expo z) h0 hr (by linarith)).1
      diffU := fun τ h0 hn hr _ => (ri τ h0 (hn.trans a5) hr).1
      diffD := fun τ h0 hn hr _ => (ri τ h0 (hn.trans a5) hr).2.1
      tempered := ⟨10, |C₄| + |C₅|, fun τ h0 hn => ⟨fun hr => (le τ h0 (hn.trans a4) hr).1.trans (by
          linarith [le_abs_self C₄, abs_nonneg C₅]), fun hr hi => ((ri τ h0 (hn.trans a5) hr).2.2.1 hi).trans (by
          linarith [le_abs_self C₅, abs_nonneg C₄]), fun hr hi => ((ri τ h0 (hn.trans a5) hr).2.2.2 hi).trans (by
          linarith [le_abs_self C₅, abs_nonneg C₄])⟩⟩
      bounded := ⟨C₃, fun t ht => (re t ht.1 (by linarith [ht.2])).2.1⟩
      jumpI := ⟨C₁, fun t ht => up t ht.1 (ht.2.trans a1)⟩
      jumpNegI := ⟨C₂, fun t ht => dn t ht.1 (ht.2.trans a2)⟩
      jumpPos := ⟨4 * C₃, fun t ht => by
        obtain ⟨e, -, b⟩ := re t ht.1 (by linarith [ht.2])
        rw [e, norm_mul, norm_mul, Complex.norm_ofNat, norm_exp, ← ofReal_div, ← ofReal_neg, ofReal_re]
        have k : Real.exp (-(-(2 * (expo z).re) / t)) ≤ Real.exp (-(δ / t)) :=
          Real.exp_le_exp.2 (neg_le_neg (div_le_div_of_nonneg_right h3 ht.1.le))
        calc _ ≤ 4 * Real.exp (-(δ / t)) * C₃ := by gcongr
          _ = _ := by ring⟩ }

end QOU.QCalculus.FiveTwoResurgence
