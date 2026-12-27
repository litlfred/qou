import QOU.Transcendental.MathlibExt.Polylog.Sign

/-!
# `SingleValued`, `reflectedPolylog_inv`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 reflectedPolylog_inv
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- The imaginary part in even weight, the real part in odd weight. -/
noncomputable def svPart (n : ℕ) : ℂ →ₗ[ℝ] ℝ := if Even n then Complex.imLm else Complex.reLm

/-- `f_c` on the disc: the part `svPart n` of `∑_{r<n} c_r (log|z|)^r Li_{n-r}(z) + c_n (log|z|)^n`. -/
noncomputable def correctedPolylog (n : ℕ) (c : ℕ → ℝ) (z : ℂ) : ℝ :=
  svPart n (∑ r ∈ Finset.range n, ((c r * Real.log ‖z‖ ^ r : ℝ) : ℂ) * polylog (n - r) z + ((c n * Real.log ‖z‖ ^ n : ℝ) : ℂ))

/-- `f_c` continued to the plane by `f_c(1/z) = (-1)^{n+1} f_c(z)`. -/
noncomputable def reflectedPolylog (n : ℕ) (c : ℕ → ℝ) (z : ℂ) : ℝ :=
  if ‖z‖ ≤ 1 then correctedPolylog n c z else (-1) ^ (n + 1) * correctedPolylog n c z⁻¹

/-- Zagier's coefficients: `(-1)^r / r!` for `r < n`, and `1 / (2 n!)` for `r = n`. The last one counts only for odd `n`. -/
noncomputable def ramakrishnanCoeff (n r : ℕ) : ℝ := if r < n then (-1) ^ r / r.factorial else 1 / (2 * n.factorial)

/-- **The single-valued polylogarithm `D_n`** (Zagier 1990, §1). For `n = 1` the series on the unit circle is not the value of the function. -/
noncomputable def singleValued (n : ℕ) : ℂ → ℝ := reflectedPolylog n (ramakrishnanCoeff n)

theorem svPart_ofReal_mul (n : ℕ) (x : ℝ) (w : ℂ) : svPart n ((x : ℂ) * w) = x * svPart n w := by
  rw [← real_smul, map_smul, smul_eq_mul]

theorem svPart_conj (n : ℕ) (w : ℂ) : svPart n (starRingEnd ℂ w) = (-1) ^ (n + 1) * svPart n w := by
  unfold svPart
  split_ifs with h
  · rw [h.add_one.neg_one_pow]; simp
  · rw [(Nat.not_even_iff_odd.1 h).add_one.neg_one_pow]; simp

theorem correctedPolylog_conj (n : ℕ) (c : ℕ → ℝ) (z : ℂ) :
    correctedPolylog n c (starRingEnd ℂ z) = (-1) ^ (n + 1) * correctedPolylog n c z := by
  rw [correctedPolylog, correctedPolylog, ← svPart_conj]
  simp only [map_add, map_sum, map_mul, conj_ofReal, polylog_conj, RCLike.norm_conj]

/-- `f_c(1/z) = (-1)^{n+1} f_c(z)` for every `z ≠ 0`. -/
theorem reflectedPolylog_inv (n : ℕ) (c : ℕ → ℝ) {z : ℂ} (hz : z ≠ 0) :
    reflectedPolylog n c z⁻¹ = (-1) ^ (n + 1) * reflectedPolylog n c z := by
  have hp : 0 < ‖z‖ := norm_pos_iff.mpr hz
  have hs : ((-1 : ℝ) ^ (n + 1)) * (-1) ^ (n + 1) = 1 := by rw [← mul_pow]; simp
  rcases lt_trichotomy ‖z‖ 1 with h | h | h
  · have h' : ¬ ‖z⁻¹‖ ≤ 1 := by rw [norm_inv, not_le]; exact (one_lt_inv₀ hp).mpr h
    rw [reflectedPolylog, if_neg h', reflectedPolylog, if_pos h.le, inv_inv]
  · have : z⁻¹ = starRingEnd ℂ z := by
      rw [inv_def, normSq_eq_norm_sq, h]; simp
    rw [this, reflectedPolylog, reflectedPolylog, RCLike.norm_conj, if_pos h.le, if_pos h.le, correctedPolylog_conj]
  · have h' : ‖z⁻¹‖ ≤ 1 := by rw [norm_inv]; exact (inv_le_one₀ hp).mpr h.le
    rw [reflectedPolylog, if_pos h', reflectedPolylog, if_neg (not_le.mpr h), ← mul_assoc, hs, one_mul]

end Polylog
