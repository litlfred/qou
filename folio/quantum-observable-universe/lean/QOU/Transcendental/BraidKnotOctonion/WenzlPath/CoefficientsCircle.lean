import BraidKnotOctonion.WenzlPath.LemmaTwoOne
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The coefficients `a_d(q)` on the unit circle (Wenzl 1988, Lemma 2.1 (v))

For `q = e^{2πix}` one has `a_d(q) = sin((d+1)πx) / (2 cos(πx) sin(dπx))`, a real number, and

`a_d - a_{d+1} = sin²(πx) / (2 cos(πx) sin(dπx) sin((d+1)πx))`.

Archimedean step: T3 wenzl_lemma_2_1_v
-/

set_option autoImplicit false

namespace QOU.WenzlPath.LemmaTwoOne

open Complex

/-- **Wenzl 1988, Lemma 2.1 (v)**: let `q = e^{2πix}` with `0 < x < 1/2`. The numbers `a_d(q)`, `1 ≤ d`,
`dx < 1`, are real. If `1/x` is not an integer and `N = [1/x]`, then
`a_1 > a_2 > ⋯ > a_{N-1} > 0 > a_N`. If `x = 1/n`, then `a_1 > a_2 > ⋯ > a_{n-1} = 0`. -/
theorem wenzl_lemma_2_1_v (x : ℝ) (hx0 : 0 < x) (hx1 : x < 1 / 2) (q : ℂˣ)
    (hq : (q : ℂ) = exp (2 * Real.pi * I * x)) :
    ∃ a : ℕ → ℝ, (∀ d : ℕ, 1 ≤ d → d * x < 1 → aCoeff q d = (a d : ℂ)) ∧
      ((∀ n : ℕ, 1 / x ≠ n) →
        (∀ d : ℕ, 1 ≤ d → d + 1 ≤ ⌊1 / x⌋₊ → a (d + 1) < a d) ∧
        2 ≤ ⌊1 / x⌋₊ ∧ ⌊1 / x⌋₊ * x < 1 ∧ 0 < a (⌊1 / x⌋₊ - 1) ∧ a ⌊1 / x⌋₊ < 0) ∧
      ∀ n : ℕ, x = 1 / n →
        (∀ d : ℕ, 1 ≤ d → d + 1 ≤ n - 1 → a (d + 1) < a d) ∧ a (n - 1) = 0 := by
  set θ := Real.pi * x with hθ
  have hπ := Real.pi_pos
  have hcos : 0 < Real.cos θ := Real.cos_pos_of_mem_Ioo ⟨by nlinarith, by nlinarith⟩
  have hsin : ∀ d : ℕ, 1 ≤ d → d * x < 1 → 0 < Real.sin (d * θ) := fun d h1 h2 => by
    have : (1 : ℝ) ≤ d := by exact_mod_cast h1
    exact Real.sin_pos_of_pos_of_lt_pi (by positivity) (by nlinarith)
  have hsin1 : 0 < Real.sin θ := by simpa using hsin 1 le_rfl (by push_cast; linarith)
  have hs : ∀ d : ℕ, Real.sin ((d + 1 : ℕ) * θ) = Real.sin (d * θ) * Real.cos θ
      + Real.cos (d * θ) * Real.sin θ := fun d => by
    rw [← Real.sin_add]; congr 1; push_cast; ring
  have hc : ∀ d : ℕ, Real.cos ((d + 1 : ℕ) * θ) = Real.cos (d * θ) * Real.cos θ
      - Real.sin (d * θ) * Real.sin θ := fun d => by
    rw [← Real.cos_add]; congr 1; push_cast; ring
  let a : ℕ → ℝ := fun d => Real.sin ((d + 1 : ℕ) * θ) / (2 * Real.cos θ * Real.sin (d * θ))
  have hanti : ∀ d : ℕ, 1 ≤ d → (d + 1 : ℕ) * x < 1 → a (d + 1) < a d := fun d h1 h2 => by
    have p1 := hsin d h1 (by push_cast at h2; linarith)
    have p2 := hsin (d + 1) (by omega) h2
    rw [div_lt_div_iff₀ (by positivity) (by positivity)]
    have k : Real.sin ((d + 1 : ℕ) * θ) * Real.sin ((d + 1 : ℕ) * θ)
        - Real.sin ((d + 1 + 1 : ℕ) * θ) * Real.sin (d * θ) = Real.sin θ ^ 2 := by
      rw [hs (d + 1), hc d, hs d]
      linear_combination Real.sin θ ^ 2 * Real.sin_sq_add_cos_sq (d * θ)
    nlinarith [mul_pos hcos (pow_pos hsin1 2)]
  have hpos : ∀ d : ℕ, 1 ≤ d → (d + 1 : ℕ) * x < 1 → 0 < a d := fun d h1 h2 => by
    have p1 := hsin d h1 (by push_cast at h2; linarith)
    have p2 := hsin (d + 1) (by omega) h2
    exact div_pos p2 (by positivity)
  refine ⟨a, fun d h1 h2 => ?_, fun hn => ?_, ?_⟩
  · have p1 := hsin d h1 h2
    set w := exp (θ * I)
    set v := exp (-(θ * I))
    have hwv : w * v = 1 := by rw [← exp_add, add_neg_cancel, exp_zero]
    have hw : (q : ℂ) = w ^ 2 := by
      rw [hq, ← exp_nat_mul]; congr 1; rw [hθ]; push_cast; ring
    have hS : ∀ k : ℕ, (Real.sin (k * θ) : ℂ) = (v ^ k - w ^ k) * I / 2 := fun k => by
      rw [← exp_nat_mul, ← exp_nat_mul, ofReal_sin, Complex.sin]
      push_cast
      congr 4 <;> ring
    have hC : (Real.cos θ : ℂ) = (w + v) / 2 := by
      rw [ofReal_cos, Complex.cos, neg_mul]
    have hWV : w ^ d * v ^ d = 1 := by rw [← mul_pow, hwv, one_pow]
    have n1 : (1 + (q : ℂ)) ≠ 0 := by
      have : (1 + (q : ℂ)) = w * (2 * Real.cos θ) := by rw [hw, hC]; linear_combination -hwv
      rw [this]
      exact mul_ne_zero (exp_ne_zero _) (mul_ne_zero two_ne_zero (by exact_mod_cast hcos.ne'))
    have n2 : 1 - (q : ℂ) ^ d ≠ 0 := by
      intro h
      have : (Real.sin (d * θ) : ℂ) = 0 := by
        rw [hS]
        have h3 : w ^ d * (v ^ d - w ^ d) = 0 := by
          rw [hw, ← pow_mul, mul_comm 2 d, pow_mul] at h
          linear_combination hWV + h
        rw [(mul_eq_zero.mp h3).resolve_left (pow_ne_zero _ (exp_ne_zero _))]; simp
      exact p1.ne' (by exact_mod_cast this)
    have o := one_sub_mul_qInt q (d : ℤ)
    rw [zpow_natCast, Units.val_pow_eq_pow_val] at o
    have u : IsUnit (qInt q (d : ℤ)) := by
      refine isUnit_iff_ne_zero.mpr fun h => n2 ?_
      rw [← o, h, mul_zero]
    have sp := aCoeff_spec n1.isUnit u
    have hi := Ring.mul_inverse_cancel _ u
    apply mul_left_cancel₀ (mul_ne_zero n1 n2)
    have t1 : (1 + (q : ℂ)) * (1 - (q : ℂ) ^ d) * aCoeff q d = 1 - (q : ℂ) ^ (d + 1) := by
      rw [pow_succ]
      linear_combination (1 - (q : ℂ) ^ d) * sp - Ring.inverse (qInt q (d : ℤ)) * o
        + (1 - (q : ℂ)) * hi
    have hd0 : (2 * Real.cos θ * Real.sin (d * θ) : ℂ) ≠ 0 := by
      exact_mod_cast (by positivity : 2 * Real.cos θ * Real.sin (d * θ) ≠ 0)
    rw [t1]
    simp only [a, ofReal_div, ofReal_mul, ofReal_ofNat]
    rw [← mul_div_assoc, eq_div_iff hd0, hS, hS, hC, hw]
    have hz : w * w ^ d ≠ 0 := mul_ne_zero (exp_ne_zero _) (pow_ne_zero _ (exp_ne_zero _))
    apply mul_left_cancel₀ hz
    simp only [pow_succ, pow_zero, one_mul, mul_pow]
    linear_combination (1 - (w * w) ^ d * (w * w)) * I / 2 * (hwv * (w ^ d * (v ^ d - w ^ d))
      + (w ^ 2 + 1) * hWV) - (1 + w ^ 2) * (1 - (w * w) ^ d) * I / 2 * (hwv * (w ^ d * v ^ d) + hWV)
  · have hx' : 0 < 1 / x := one_div_pos.mpr hx0
    set N := ⌊1 / x⌋₊
    have h1 : (N : ℝ) < 1 / x := lt_of_le_of_ne (Nat.floor_le hx'.le) (hn N).symm
    have h2 : 1 / x < N + 1 := Nat.lt_floor_add_one _
    have h3 : (N : ℝ) * x < 1 := (lt_div_iff₀ hx0).mp h1
    have h4 : 1 < ((N : ℝ) + 1) * x := (div_lt_iff₀ hx0).mp h2
    have h5 : 2 ≤ N := Nat.le_floor (by push_cast; rw [le_div_iff₀ hx0]; linarith)
    refine ⟨fun d hd hN => hanti d hd (lt_of_le_of_lt ?_ h3), h5, h3, ?_, ?_⟩
    · exact mul_le_mul_of_nonneg_right (by exact_mod_cast hN) hx0.le
    · exact hpos (N - 1) (by omega) (by rwa [Nat.sub_add_cancel (by omega : 1 ≤ N)])
    · refine div_neg_of_neg_of_pos ?_ (mul_pos (by positivity) (hsin N (by omega) h3))
      rw [← Real.sin_sub_two_pi]
      push_cast
      exact Real.sin_neg_of_neg_of_neg_pi_lt (by nlinarith) (by nlinarith)
  · intro n hn
    have hn0 : (n : ℝ) ≠ 0 := by rintro h; rw [h] at hn; simp at hn; exact hx0.ne' hn
    have h1 : (n : ℝ) * x = 1 := by rw [hn, mul_one_div_cancel hn0]
    have h2 : 3 ≤ n := by
      by_contra h
      have h3 : (n : ℝ) ≤ 2 := by exact_mod_cast (by omega : n ≤ 2)
      nlinarith
    refine ⟨fun d hd hN => hanti d hd ?_, ?_⟩
    · have h3 : ((d + 1 : ℕ) : ℝ) < n := by exact_mod_cast (by omega : d + 1 < n)
      nlinarith
    · change Real.sin ((n - 1 + 1 : ℕ) * θ) / _ = 0
      rw [Nat.sub_add_cancel (by omega : 1 ≤ n), hθ,
        show (n : ℝ) * (Real.pi * x) = Real.pi by linear_combination Real.pi * h1, Real.sin_pi, zero_div]

end QOU.WenzlPath.LemmaTwoOne
