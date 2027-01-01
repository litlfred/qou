import QOU.Transcendental.HyperbolicVolume.Angled.Statement

/-!
# The three parameters of a triangle

Let `α`, `β`, `γ` be the angles of a triangle. The parameter at the corner `α` is `w = sin β / sin γ · e^{iα}`, and the next one is `1 / (1 - w)`.

**Why.** Since `γ = π - α - β`, `sin γ - sin β e^{iα} = sin α e^{-iβ}`.

Archimedean step: T3 one_sub_shape_mul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

/-- **The next parameter of a triangle is `1 / (1 - w)`.** -/
theorem one_sub_shape_mul {n : ℕ} {p : Fin n × Fin 3 → ℝ} (hp : ∀ i c, 0 < p (i, c)) (ht : ∀ i, ∑ c, p (i, c) = Real.pi) (i : Fin n) (c : Fin 3) :
    (1 - shape p (i, c)) * shape p (i, c + 1) = 1 := by
  have hs : p (i, c) + p (i, c + 1) + p (i, c + 2) = Real.pi := by
    rw [← ht i, Fin.sum_univ_three]
    fin_cases c
    · rfl
    · show p (i, 1) + p (i, 2) + p (i, 0) = _
      ring
    · show p (i, 2) + p (i, 0) + p (i, 1) = _
      ring
  have h0 := hp i c
  have h1 := hp i (c + 1)
  have h2 := hp i (c + 2)
  have s0 : (Real.sin (p (i, c)) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (Real.sin_pos_of_pos_of_lt_pi h0 (by linarith)).ne'
  have s2 : (Real.sin (p (i, c + 2)) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (Real.sin_pos_of_pos_of_lt_pi h2 (by linarith)).ne'
  have e2 : (Real.sin (p (i, c + 2)) : ℂ) = Real.sin (p (i, c)) * Real.cos (p (i, c + 1)) + Real.cos (p (i, c)) * Real.sin (p (i, c + 1)) := by
    rw [show p (i, c + 2) = Real.pi - (p (i, c) + p (i, c + 1)) by linarith, Real.sin_pi_sub, Real.sin_add]
    push_cast
    ring
  have hc : (Real.sin (p (i, c + 1)) : ℂ) ^ 2 + Real.cos (p (i, c + 1)) ^ 2 = 1 := by exact_mod_cast Real.sin_sq_add_cos_sq _
  have a1 : c + 1 + 1 = c + 2 := by rw [add_assoc]; rfl
  have a2 : c + 1 + 2 = c := by rw [add_assoc]; exact add_zero c
  have k : (Real.sin (p (i, c + 2)) : ℂ) - Real.sin (p (i, c + 1)) * (Real.cos (p (i, c)) + Real.sin (p (i, c)) * Complex.I) =
      Real.sin (p (i, c)) * (Real.cos (p (i, c + 1)) - Real.sin (p (i, c + 1)) * Complex.I) := by
    rw [e2]; ring
  have k2 : ((Real.cos (p (i, c + 1)) : ℂ) - Real.sin (p (i, c + 1)) * Complex.I) * (Real.cos (p (i, c + 1)) + Real.sin (p (i, c + 1)) * Complex.I) = 1 := by
    linear_combination hc - (Real.sin (p (i, c + 1)) : ℂ) ^ 2 * Complex.I_sq
  rw [shape, shape]
  simp only [a1, a2, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
  rw [Complex.ofReal_div, Complex.ofReal_div, one_sub_div_mul_div_eq k s0 s2 k2]
where
  one_sub_div_mul_div_eq {a b c u v : ℂ} (k : c - b * u = a * v) (ha : a ≠ 0) (hc : c ≠ 0) {w : ℂ} (hv : v * w = 1) :
      (1 - b / c * u) * (c / a * w) = 1 := by
    field_simp
    linear_combination w * k + a * hv

end QOU.HyperbolicVolume.Angled
