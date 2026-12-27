import QOU.Transcendental.MathlibExt.Polylog.Sign.RePolylogINeg

/-!
# `Sign`, step 20 of 23: `strictAntiOn_re_polylog_circle`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 strictAntiOn_re_polylog_circle
-/

namespace Polylog
open Complex

/-- `θ ↦ Re Li_m(e^{iθ})` is strictly decreasing on `[0, π]`, for `m ≥ 3`: its derivative is `-Im Li_{m-1}(e^{iθ})`. -/
theorem strictAntiOn_re_polylog_circle {m : ℕ} (hm : 3 ≤ m) :
    StrictAntiOn (fun t : ℝ => (polylog m (exp (t * I))).re) (Set.Icc 0 Real.pi) := by
  obtain ⟨s, rfl⟩ : ∃ s, m = s + 1 := ⟨m - 1, by omega⟩
  have hd : ∀ t : ℝ, HasDerivAt (fun t : ℝ => (polylog (s + 1) (exp (t * I))).re)
      (-(polylog s (exp (t * I))).im) t := fun t => by
    have := Complex.reCLM.hasFDerivAt.comp_hasDerivAt t (hasDerivAt_polylog_circle (s := s) (by omega) t)
    exact this.congr_deriv (by simp)
  refine strictAntiOn_of_deriv_neg (convex_Icc _ _)
    (fun t _ => (hd t).continuousAt.continuousWithinAt) fun t ht => ?_
  rw [interior_Icc] at ht
  rw [(hd t).deriv, neg_lt_zero]
  refine im_polylog_pos_of_norm_le (by omega) (by rw [norm_exp_ofReal_mul_I]) ?_
  rw [exp_ofReal_mul_I_im]
  exact Real.sin_pos_of_pos_of_lt_pi ht.1 ht.2

end Polylog
