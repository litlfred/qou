import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import QOU.Transcendental.MassTheory.FiveTwoVolume.PhaseDefs

/-!
# The critical point of the phase

Archimedean step: T3 exists_saddle
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex

/-- **The critical point**: there is `τ₀ = t₀ + iη` with `1/2 < t₀ < 1` and `η > 0` such that `X = e^{2πiτ₀}` satisfies `(1 - X)³ = -X` and `Im X < 0`,
and the derivative of the phase vanishes at `τ₀`. Here `r = 1 + ((9 + √69)/18)^{1/3} + ((9 - √69)/18)^{1/3}` is the real root of `r³ - 3r² + 2r - 1`, and `X` has norm `r^{-1/2}`. -/
theorem exists_saddle : ∃ t₀ η : ℝ, 1 / 2 < t₀ ∧ t₀ < 1 ∧ 0 < η ∧ (cexp (2 * Real.pi * I * (t₀ + η * I))).im < 0 ∧
    (1 - cexp (2 * Real.pi * I * (t₀ + η * I))) ^ 3 = -cexp (2 * Real.pi * I * (t₀ + η * I)) ∧
    Real.pi * I * (1 - 2 * (t₀ + η * I)) + 3 * log (1 - cexp (2 * Real.pi * I * (t₀ + η * I))) = 0 := by
  -- the real root, by Cardano's formula
  obtain ⟨r, hr1, hr2, hr⟩ : ∃ r : ℝ, 2 < r ∧ r < 3 ∧ r ^ 3 - 3 * r ^ 2 + 2 * r - 1 = 0 := by
    have h69 : √69 ^ 2 = (69 : ℝ) := Real.sq_sqrt (by norm_num)
    have h69' : √69 < (9 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
    have ha : 0 < (9 + √69) / 18 := by positivity
    have hb : 0 < (9 - √69) / 18 := by linarith
    have cube : ∀ {a : ℝ}, 0 < a → (a ^ (1 / 3 : ℝ)) ^ 3 = a := fun {a} h => by
      rw [← Real.rpow_natCast, ← Real.rpow_mul h.le]; norm_num
    obtain ⟨u, hu⟩ : ∃ u, u = ((9 + √69) / 18) ^ (1 / 3 : ℝ) := ⟨_, rfl⟩
    obtain ⟨v, hv⟩ : ∃ v, v = ((9 - √69) / 18) ^ (1 / 3 : ℝ) := ⟨_, rfl⟩
    have hu0 : 0 < u := hu ▸ Real.rpow_pos_of_pos ha _
    have hv0 : 0 < v := hv ▸ Real.rpow_pos_of_pos hb _
    have hu3 : u ^ 3 = (9 + √69) / 18 := hu ▸ cube ha
    have hv3 : v ^ 3 = (9 - √69) / 18 := hv ▸ cube hb
    have huv : u * v = 1 / 3 := by
      refine (pow_left_inj₀ (by positivity) (by norm_num) three_ne_zero).1 ?_
      rw [mul_pow, hu3, hv3]; linear_combination (-1 / 324) * h69
    have hs : (u + v) ^ 3 = (u + v) + 1 := by linear_combination hu3 + hv3 + 3 * (u + v) * huv
    have h0 : 0 < u + v := by positivity
    generalize u + v = s at hs h0
    refine ⟨1 + s, ?_, ?_, by linear_combination hs⟩
    · by_contra h
      nlinarith [mul_nonneg h0.le (sub_nonneg.2 (show s ≤ 1 by linarith)), mul_nonneg (sq_nonneg s) (sub_nonneg.2 (show s ≤ 1 by linarith))]
    · by_contra h
      have h2 : 2 ≤ s := by linarith
      nlinarith [mul_nonneg (sq_nonneg s) (sub_nonneg.2 h2), mul_nonneg h0.le (sub_nonneg.2 h2)]
  have hd : 0 < 4 * (r ^ 2 - 3 * r + 2) - (3 - r) ^ 2 := by nlinarith
  obtain ⟨s, hs⟩ : ∃ s : ℝ, s = √(4 * (r ^ 2 - 3 * r + 2) - (3 - r) ^ 2) := ⟨_, rfl⟩
  have hs0 : 0 < s := hs ▸ Real.sqrt_pos.2 hd
  have hs2 : s ^ 2 = 4 * (r ^ 2 - 3 * r + 2) - (3 - r) ^ 2 := by rw [hs, Real.sq_sqrt hd.le]
  obtain ⟨x, hx⟩ : ∃ x : ℂ, x = ⟨(3 - r) / 2, -s / 2⟩ := ⟨_, rfl⟩
  have xre : x.re = (3 - r) / 2 := by rw [hx]
  have xim : x.im = -s / 2 := by rw [hx]
  have hcub : (1 - x) ^ 3 = -x := by
    apply Complex.ext
    · simp [pow_succ, xre, xim]; nlinarith
    · simp [pow_succ, xre, xim]; nlinarith
  have hns : normSq x = r ^ 2 - 3 * r + 2 := by rw [normSq_apply, xre, xim]; nlinarith
  have hx1 : ‖x‖ < 1 := by
    rw [← sq_lt_one_iff₀ (norm_nonneg _), ← normSq_eq_norm_sq, hns]; nlinarith
  have hx0 : x ≠ 0 := fun h => by rw [h] at xim; simp at xim; linarith
  have harg : arg x < 0 := arg_neg_iff.2 (by rw [xim]; linarith)
  have harg2 := neg_pi_lt_arg x
  have hπ := Real.pi_pos
  have hlog : Real.log ‖x‖ < 0 := Real.log_neg (norm_pos_iff.2 hx0) hx1
  have hX : cexp (2 * Real.pi * I * (((1 + arg x / (2 * Real.pi) : ℝ) : ℂ) + ((-Real.log ‖x‖ / (2 * Real.pi) : ℝ) : ℂ) * I)) = x := by
    have : 2 * Real.pi * I * (((1 + arg x / (2 * Real.pi) : ℝ) : ℂ) + ((-Real.log ‖x‖ / (2 * Real.pi) : ℝ) : ℂ) * I) = log x + 2 * Real.pi * I := by
      rw [log]
      have h3 : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast hπ.ne'
      push_cast; field_simp
      linear_combination -Complex.ofReal (Real.log ‖x‖) * I_sq
    rw [this, exp_add, exp_two_pi_mul_I, mul_one, exp_log hx0]
  have hA : 0 < 1 + arg x / (2 * Real.pi) - 1 / 2 := by
    have : -(1 / 2) < arg x / (2 * Real.pi) := by rw [lt_div_iff₀ (by positivity)]; linarith
    linarith
  refine ⟨1 + arg x / (2 * Real.pi), -Real.log ‖x‖ / (2 * Real.pi), by linarith, ?_, div_pos (by linarith) (by positivity), ?_, ?_, ?_⟩
  · have : arg x / (2 * Real.pi) < 0 := div_neg_of_neg_of_pos harg (by positivity)
    linarith
  · rw [hX, xim]; linarith
  · rw [hX, hcub]
  · rw [hX]
    set τ : ℂ := ((1 + arg x / (2 * Real.pi) : ℝ) : ℂ) + ((-Real.log ‖x‖ / (2 * Real.pi) : ℝ) : ℂ) * I with hτ
    have h1 : (1 - x) ≠ 0 := fun h => by rw [h] at hcub; exact hx0 (by simpa using hcub.symm)
    have e : cexp (Real.pi * I * (1 - 2 * τ) + 3 * log (1 - x)) = 1 := by
      rw [exp_add, show (3 : ℂ) * log (1 - x) = (3 : ℕ) * log (1 - x) by norm_num, exp_nat_mul, exp_log h1, hcub,
        show Real.pi * I * (1 - 2 * τ) = Real.pi * I - 2 * Real.pi * I * τ by ring, exp_sub, hX, exp_pi_mul_I]
      field_simp
    obtain ⟨n, hn⟩ := exp_eq_one_iff.1 e
    have him := congrArg im hn
    have a1 : (Real.pi * I * (1 - 2 * τ) + 3 * log (1 - x)).im = Real.pi * (1 - 2 * (1 + arg x / (2 * Real.pi))) + 3 * arg (1 - x) := by
      have : ∀ A B : ℝ, (Real.pi * I * (1 - 2 * ((A : ℂ) + (B : ℂ) * I)) + 3 * log (1 - x)).im = Real.pi * (1 - 2 * A) + 3 * arg (1 - x) :=
        fun A B => by simp [log_im]
      exact this _ _
    have a2 : (n * (2 * Real.pi * I) : ℂ).im = n * (2 * Real.pi) := by simp
    have a3 : Real.pi * (1 - 2 * (1 + arg x / (2 * Real.pi))) = -Real.pi - arg x := by field_simp; ring
    rw [a1, a2, a3] at him
    have b1 : 0 < arg (1 - x) := by
      have : 0 ≤ arg (1 - x) := arg_nonneg_iff.2 (by simp [xim]; linarith)
      refine lt_of_le_of_ne this fun h => ?_
      have := (arg_eq_zero_iff.1 h.symm).2
      simp [xim] at this; linarith
    have b2 : arg (1 - x) < Real.pi / 2 := by
      refine (abs_lt.1 (abs_arg_lt_pi_div_two_iff.2 (Or.inl ?_))).2
      simp [xre]; linarith
    have c1 : (-1 : ℝ) < n := by nlinarith
    have c2 : (n : ℝ) < 1 := by nlinarith
    have c1 : -1 < n := by exact_mod_cast c1
    have c2 : n < 1 := by exact_mod_cast c2
    rw [hn, show n = 0 by omega]; simp

end QOU.Mass.FiveTwoVolume
