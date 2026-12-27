import QOU.Transcendental.MathlibExt.Polylog.Sign.BlochRamakrishnanNeZeroIff

/-!
# `Sign`, step 12 of 23: `hasDerivAt_polylog_circle`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 hasDerivAt_polylog_circle
-/

namespace Polylog
open Complex

/-- `d/dθ Li_{s+1}(e^{iθ}) = i Li_s(e^{iθ})` for `s ≥ 2`. -/
theorem hasDerivAt_polylog_circle {s : ℕ} (hs : 2 ≤ s) (θ : ℝ) :
    HasDerivAt (fun t : ℝ => polylog (s + 1) (exp (t * I))) (I * polylog s (exp (θ * I))) θ := by
  have hd : ∀ n : ℕ, ∀ t : ℝ, HasDerivAt (fun t : ℝ => term (s + 1) (exp (t * I)) n)
      (I * term s (exp (t * I)) n) t := fun n t => by
    have h0 : HasDerivAt (fun v : ℂ => exp (v * I)) (exp ((t : ℂ) * I) * I) (t : ℂ) := by
      simpa using ((hasDerivAt_id (t : ℂ)).mul_const I).cexp
    have h1 := (((h0.pow (n + 1)).div_const (((n + 1 : ℕ) : ℂ) ^ (s + 1)))).comp_ofReal
    refine h1.congr_deriv ?_
    have : ((n + 1 : ℕ) : ℂ) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero n
    simp only [term, Nat.add_sub_cancel]
    field_simp
    ring
  have hb : ∀ n : ℕ, ∀ t : ℝ, ‖I * term s (exp (t * I)) n‖ ≤ 1 / ((n + 1 : ℕ) : ℝ) ^ s :=
    fun n t => by
      rw [norm_mul, norm_I, one_mul, norm_term, norm_exp_ofReal_mul_I]
      exact realTerm_le_inv zero_le_one le_rfl s n
  have h := hasDerivAt_tsum (summable_one_div_succ_pow hs) hd hb
    (y₀ := θ) (summable_term_of_norm_le (by rw [norm_exp_ofReal_mul_I]) (by omega)) θ
  rw [tsum_mul_left] at h
  exact h

end Polylog
