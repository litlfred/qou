import QOU.MassTheory.GenerationTwistTrace
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The generation twist and the traces it moves, every item

Let `σ² = (q - q⁻¹) σ + 1` and let `tr` be additive and linear over the scalars. Along the generations
`aₖ = tr(σ²ᵏ x)`:

* `step_plus`, `step_minus`: `aₖ₊₁ - q² aₖ = q⁻²ᵏ (a₁ - q² a₀)` and `aₖ₊₁ - q⁻² aₖ = q²ᵏ (a₁ - q⁻² a₀)`.
* `ratio_tends`: over an archimedean ordered ring with `q > 1`, if the `q²` component `a₁ - q⁻² a₀` is not zero, then
  for every `ε > 0` all but finitely many `k` have `aₖ ≠ 0` and `|aₖ₊₁ - q² aₖ| ≤ ε |aₖ|`: the ratio of consecutive
  generations tends to `q²`.
* `generation_twist_trace_every_item`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.GenerationTwistTrace

section recurrence

variable {K : Type*} [CommRing K] {q qi : K} (hq : q * qi = 1) {a : ℕ → K}
  (ha : ∀ k, a (k + 2) = (q ^ 2 + qi ^ 2) * a (k + 1) - a k)

include hq ha

theorem step_plus (k : ℕ) : a (k + 1) - q ^ 2 * a k = qi ^ (2 * k) * (a 1 - q ^ 2 * a 0) := by
  induction k with
  | zero => ring
  | succ k ih =>
    rw [ha, mul_add, pow_add]
    linear_combination qi ^ 2 * ih + (q * qi + 1) * a k * hq

theorem step_minus (k : ℕ) : a (k + 1) - qi ^ 2 * a k = q ^ (2 * k) * (a 1 - qi ^ 2 * a 0) := by
  induction k with
  | zero => ring
  | succ k ih =>
    rw [ha, mul_add, pow_add]
    linear_combination q ^ 2 * ih + (q * qi + 1) * a k * hq

end recurrence

/-- **The ratio of consecutive generations tends to `q²`** when the `q²` component is not zero. -/
theorem ratio_tends {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Archimedean K] {q qi : K}
    (hq : q * qi = 1) (h1 : 1 < q) {a : ℕ → K} (ha : ∀ k, a (k + 2) = (q ^ 2 + qi ^ 2) * a (k + 1) - a k)
    (hp : a 1 - qi ^ 2 * a 0 ≠ 0) (ε : K) (hε : 0 < ε) :
    ∃ N, ∀ k, N ≤ k → a k ≠ 0 ∧ |a (k + 1) - q ^ 2 * a k| ≤ ε * |a k| := by
  set p := a 1 - qi ^ 2 * a 0 with hpdef
  set r := a 1 - q ^ 2 * a 0 with hrdef
  have q0 : 0 < q := one_pos.trans h1
  have i0 : 0 < qi := by
    by_contra h
    have := mul_nonpos_of_nonneg_of_nonpos q0.le (not_lt.1 h)
    rw [hq] at this
    exact absurd this (not_le.2 one_pos)
  have i1 : qi < 1 := by
    by_contra h
    have := mul_lt_mul' (not_lt.1 h) h1 zero_le_one i0
    rw [mul_comm qi, hq, one_mul] at this
    exact lt_irrefl _ this
  set D := q ^ 2 - qi ^ 2 with hD
  have D0 : 0 < D := by
    have : qi ^ 2 < q ^ 2 := pow_lt_pow_left₀ (i1.trans h1) i0.le two_ne_zero
    exact sub_pos.2 this
  have hr0 := abs_nonneg r
  have hεp : 0 < ε * |p| := mul_pos hε (abs_pos.2 hp)
  obtain ⟨n, hn⟩ := Archimedean.arch ((D + ε) * |r| + 1) hεp
  obtain ⟨N, hN⟩ := pow_unbounded_of_one_lt (n : K) h1
  refine ⟨N, fun k hk => ?_⟩
  have big : (n : K) ≤ q ^ (2 * k) := hN.le.trans (pow_le_pow_right₀ h1.le (by omega))
  have small : qi ^ (2 * k) ≤ 1 := pow_le_one₀ i0.le i1.le
  have small0 : 0 ≤ qi ^ (2 * k) := pow_nonneg i0.le _
  have key : (D + ε) * |r| + 1 ≤ ε * |p| * q ^ (2 * k) := by
    rw [nsmul_eq_mul, mul_comm (n : K)] at hn
    exact hn.trans (mul_le_mul_of_nonneg_left big hεp.le)
  have e1 := step_plus hq ha k
  have e2 := step_minus hq ha k
  have e3 : D * a k = q ^ (2 * k) * p - qi ^ (2 * k) * r := by
    rw [hD]; linear_combination e2 - e1
  have qk : (0 : K) ≤ q ^ (2 * k) := (pow_pos q0 _).le
  have low : q ^ (2 * k) * |p| - |r| ≤ D * |a k| := by
    have h3 : |q ^ (2 * k) * p| - |qi ^ (2 * k) * r| ≤ |D * a k| := e3 ▸ abs_sub_abs_le_abs_sub _ _
    rw [abs_mul, abs_mul, abs_mul, abs_of_nonneg qk, abs_of_nonneg small0, abs_of_pos D0] at h3
    have h4 : qi ^ (2 * k) * |r| ≤ |r| := mul_le_of_le_one_left hr0 small
    linarith
  have main : D * |r| + 1 ≤ D * (ε * |a k|) := by
    have := mul_le_mul_of_nonneg_left low hε.le
    linarith [this, key, (by ring : ε * (q ^ (2 * k) * |p| - |r|) = ε * |p| * q ^ (2 * k) - ε * |r|),
      (by ring : ε * (D * |a k|) = D * (ε * |a k|)), (by ring : (D + ε) * |r| = D * |r| + ε * |r|)]
  have h5 : |r| ≤ ε * |a k| := le_of_mul_le_mul_left (by linarith) D0
  refine ⟨fun h0 => ?_, ?_⟩
  · rw [h0, abs_zero, mul_zero, mul_zero] at main
    linarith [mul_nonneg D0.le hr0]
  · rw [e1, abs_mul, abs_of_nonneg small0]
    exact (mul_le_of_le_one_left hr0 small).trans h5

universe u v

/-- **The generation twist, every item.** (1) `X² - hX - 1 = (X - q)(X + q⁻¹)`, and the twist satisfies
`(σ² - q²)(σ² - q⁻²) = 0`. (2) The trace recurrence. (3) The generation step, whose matrix has trace `q² + q⁻²` and
determinant `1`. (4) The generations `aₖ = tr(σ²ᵏ x)` satisfy `aₖ₊₂ = (q² + q⁻²) aₖ₊₁ - aₖ`; over an archimedean
ordered ring with `q > 1` the ratio `aₖ₊₁ / aₖ` tends to `q²` when the `q²` component `a₁ - q⁻² a₀` is not zero. -/
theorem generation_twist_trace_every_item {K : Type u} [CommRing K] {A : Type v} [Ring A] [Algebra K A] {q qi : K}
    (hq : q * qi = 1) :
    ((∀ (B : Type v) [CommRing B] [Algebra K B],
      (∀ X : B, X ^ 2 - algebraMap K B (q - qi) * X - 1 =
        (X - algebraMap K B q) * (X + algebraMap K B qi)) ∧
      ∀ s : B, s ^ 2 = algebraMap K B (q - qi) * s + 1 →
        (s ^ 2 - algebraMap K B (q ^ 2)) * (s ^ 2 - algebraMap K B (qi ^ 2)) = 0) ∧
    (∀ s : A, s ^ 2 = algebraMap K A (q - qi) * s + 1 → ∀ tr : A →+ K,
      (∀ (c : K) (y : A), tr (algebraMap K A c * y) = c * tr y) → ∀ x : A,
        (∀ k : ℕ, tr (s ^ (k + 2) * x) = (q - qi) * tr (s ^ (k + 1) * x) + tr (s ^ k * x)) ∧
        tr (s ^ 3 * x) = ((q - qi) ^ 2 + 1) * tr (s * x) + (q - qi) * tr x ∧
        tr (s ^ 2 * x) = (q - qi) * tr (s * x) + tr x ∧
        (∀ k : ℕ, tr (s ^ (2 * (k + 2)) * x) =
          (q ^ 2 + qi ^ 2) * tr (s ^ (2 * (k + 1)) * x) - tr (s ^ (2 * k) * x)) ∧
        ∀ [LinearOrder K] [IsStrictOrderedRing K] [Archimedean K], 1 < q → tr (s ^ 2 * x) - qi ^ 2 * tr x ≠ 0 →
          ∀ ε : K, 0 < ε → ∃ N, ∀ k, N ≤ k → tr (s ^ (2 * k) * x) ≠ 0 ∧
            |tr (s ^ (2 * (k + 1)) * x) - q ^ 2 * tr (s ^ (2 * k) * x)| ≤ ε * |tr (s ^ (2 * k) * x)|)) ∧
    ((q - qi) ^ 2 + 1) + 1 = (q - qi) ^ 2 + 2 ∧ (q - qi) ^ 2 + 2 = q ^ 2 + qi ^ 2 ∧
    ((q - qi) ^ 2 + 1) * 1 - (q - qi) * (q - qi) = 1 := by
  obtain ⟨h1, h2, h3⟩ := generation_twist_trace (K := K) (A := A) hq
  refine ⟨⟨h1, fun s hs tr htr x => ?_⟩, h3⟩
  obtain ⟨r1, r2, r3⟩ := h2 s hs tr htr x
  have r4 : ∀ k : ℕ, tr (s ^ (2 * (k + 2)) * x) =
      (q ^ 2 + qi ^ 2) * tr (s ^ (2 * (k + 1)) * x) - tr (s ^ (2 * k) * x) := fun k => by
    have a1 := r1 (2 * k + 2)
    have a2 := r1 (2 * k + 1)
    have a3 := r1 (2 * k)
    rw [show 2 * (k + 2) = 2 * k + 2 + 2 by ring, show 2 * (k + 1) = 2 * k + 2 by ring]
    linear_combination a1 + (q - qi) * a2 - a3 - 2 * tr (s ^ (2 * k + 2) * x) * hq
  refine ⟨r1, r2, r3, r4, fun {_ _ _} hq1 hp ε hε => ?_⟩
  exact ratio_tends (a := fun k => tr (s ^ (2 * k) * x)) hq hq1 r4 (by simpa using hp) ε hε

end QOU.MassTheory.GenerationTwistTrace
