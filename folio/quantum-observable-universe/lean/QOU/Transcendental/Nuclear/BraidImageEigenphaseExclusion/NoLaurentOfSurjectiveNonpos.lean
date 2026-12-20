import QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion.CosNegTwoPiMulAddPi
import QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion

/-!
# `BraidImageEigenphaseExclusion`, step 5 of 7: `no_laurent_of_surjective_nonpos`

Split from `QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 no_laurent_of_surjective_nonpos
-/

set_option autoImplicit false

namespace QOU.QBeta.BraidImageEigenphase

open Real Polynomial

/-- **The core exclusion.**  If `α` attains every non-positive real on `[1,∞)`,
then `2 cos (α ·)` is not a Laurent polynomial `P(s)/s^N` there. -/
theorem no_laurent_of_surjective_nonpos
    (α : ℝ → ℝ)
    (hsurj : ∀ y : ℝ, y ≤ 0 → ∃ s : ℝ, 1 ≤ s ∧ α s = y)
    (P : ℝ[X]) (N : ℕ)
    (heq : ∀ s : ℝ, 1 ≤ s → 2 * Real.cos (α s) = P.eval s / s ^ N) :
    False := by
  -- A point of `[1,∞)` where `2 cos (α ·)` takes value `v` forces
  -- `(P - C v * X^N).IsRoot`.
  have root_of : ∀ (v s : ℝ), 1 ≤ s → 2 * Real.cos (α s) = v →
      (P - C v * X ^ N).IsRoot s := by
    intro v s hs hv
    have hs0 : (0 : ℝ) < s := lt_of_lt_of_le zero_lt_one hs
    have hpow : (s : ℝ) ^ N ≠ 0 := pow_ne_zero _ (ne_of_gt hs0)
    have : P.eval s / s ^ N = v := by rw [← heq s hs, hv]
    have hPv : P.eval s = v * s ^ N := by
      field_simp at this; linarith [this]
    simp [Polynomial.IsRoot, hPv]
  -- From a family of witnesses with pairwise distinct `α`-values we get an
  -- infinite root set, hence `P = C v * X^N`.
  have forced : ∀ (v : ℝ) (y : ℕ → ℝ), (∀ k, y k ≤ 0) → Function.Injective y →
      (∀ k, Real.cos (y k) = v / 2) → P = C v * X ^ N := by
    intro v y hnonpos hinj hcos
    choose f hf1 hf2 using fun k : ℕ => hsurj (y k) (hnonpos k)
    have hfinj : Function.Injective f := by
      intro a b hab
      exact hinj (by rw [← hf2 a, ← hf2 b, hab])
    have hmem : ∀ k : ℕ, f k ∈ {x : ℝ | (P - C v * X ^ N).IsRoot x} := by
      intro k
      refine root_of v (f k) (hf1 k) ?_
      rw [hf2 k, hcos k]; ring
    have hinf : {x : ℝ | (P - C v * X ^ N).IsRoot x}.Infinite :=
      Set.infinite_of_injective_forall_mem hfinj hmem
    have := Polynomial.eq_zero_of_infinite_isRoot (P - C v * X ^ N) hinf
    linear_combination (norm := ring_nf) this
  -- Even multiples of `2π`: `cos = 1`, so `P = C 2 * X^N`.
  have hEven : P = C 2 * X ^ N := by
    refine forced 2 (fun k => -((k : ℝ) * (2 * π))) (fun k => ?_) (fun a b hab => ?_)
      (fun k => by rw [cos_neg_two_pi_mul k]; norm_num)
    · have : (0 : ℝ) ≤ (k : ℝ) * (2 * π) := by positivity
      linarith
    · have hpi : (0 : ℝ) < 2 * π := by positivity
      have : (a : ℝ) * (2 * π) = (b : ℝ) * (2 * π) := by linarith [neg_injective hab]
      exact_mod_cast mul_right_cancel₀ (ne_of_gt hpi) this
  -- Odd multiples of `π`: `cos = -1`, so `P = C (-2) * X^N`.
  have hOdd : P = C (-2 : ℝ) * X ^ N := by
    refine forced (-2) (fun k => -((k : ℝ) * (2 * π) + π)) (fun k => ?_) (fun a b hab => ?_)
      (fun k => by rw [cos_neg_two_pi_mul_add_pi k]; norm_num)
    · have h1 : (0 : ℝ) ≤ (k : ℝ) * (2 * π) := by positivity
      have h2 : (0 : ℝ) < π := Real.pi_pos
      linarith
    · have hpi : (0 : ℝ) < 2 * π := by positivity
      have : (a : ℝ) * (2 * π) = (b : ℝ) * (2 * π) := by linarith [neg_injective hab]
      exact_mod_cast mul_right_cancel₀ (ne_of_gt hpi) this
  -- `C 2 * X^N = C (-2) * X^N` is false: compare the `N`-th coefficient.
  have : (2 : ℝ) = -2 := by
    have h := hEven.symm.trans hOdd
    have := congrArg (fun p : ℝ[X] => p.coeff N) h
    simpa using this
  norm_num at this

end QOU.QBeta.BraidImageEigenphase
