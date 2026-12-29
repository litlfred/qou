import QOU.Transcendental.MathlibExt.MedianSum.Flip.LogFlip

/-!
# The substitution `t ↦ -1/(c²t)` in the ray integral

If `G(t) t^{p+2} = C₀ G'(-1/(c²t))`, the ray integral of `G` at `w` is a multiple of the ray
integral of `G'` at `-1/(c²w)`. The multiple has the factor `e^{± iπp}`, with the sign of
`arg w - arg t`: it comes from the branch of `(1 - t/w)^p`.

Archimedean step: T2 ray_flip
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- **The substitution**, for the ray `arg t = β` with `β ≠ arg w`; `s` is the sign of
`arg w - β`. -/
theorem ray_flip {G G' : ℂ → ℂ} {p L : ℝ} {C₀ : ℂ}
    (hGG : ∀ ζ : ℂ, 0 < ζ.im → ζ.im < Real.pi →
      G (exp ζ) * exp ((p + 2) * ζ) = C₀ * G' (exp (invFlip L ζ)))
    {w : ℂ} (hw : 0 < w.im) {β s : ℝ} (h0 : 0 < β) (h1 : β < Real.pi)
    (hs : s = 1 ∧ β < w.arg ∨ s = -1 ∧ w.arg < β) :
    C₀ * ray G' (p + 1) p (Real.pi - β) (exp (invFlip L (log w))) =
      exp ((p + 1) * (Real.pi * I - L) + p * (s * Real.pi * I - log w)) * ray G (p + 1) p β w := by
  have hw0 : w ≠ 0 := fun h0 => by simp [h0] at hw
  have ha0 : 0 < w.arg := by
    refine lt_of_le_of_ne (arg_nonneg_iff.2 hw.le) fun h0 => ?_
    exact hw.ne' (arg_eq_zero_iff.1 h0.symm).2
  have ha1 : w.arg < Real.pi := arg_lt_pi_iff.2 (.inr hw.ne')
  have key : ∀ x : ℝ, C₀ * intg G' (p + 1) p (exp (invFlip L (log w)))
      (((-x - L : ℝ) : ℂ) + (Real.pi - β : ℝ) * I) =
      exp ((p + 1) * (Real.pi * I - L) + p * (s * Real.pi * I - log w)) *
        intg G (p + 1) p w (x + β * I) := fun x => by
    set ζ : ℂ := x + β * I with hζ
    have him : ζ.im = β := by simp [hζ]
    have e1 : ((-x - L : ℝ) : ℂ) + (Real.pi - β : ℝ) * I = invFlip L ζ := by
      rw [invFlip, hζ]; push_cast; ring
    have hW : (log w).im = w.arg := log_im w
    obtain ⟨n1, n2, hlog⟩ := log_flip (W := log w) (ζ := ζ) (s := s) (by rwa [hW, him]) (by
      rw [hW, him, abs_lt]; constructor <;> linarith)
    have e2 : 1 - exp (invFlip L (log w)) * exp (-invFlip L ζ) = 1 - exp (ζ - log w) := by
      rw [← exp_add]; congr 2; simp only [invFlip]; ring
    have e3 : 1 - w * exp (-ζ) = 1 - exp (log w - ζ) := by
      rw [sub_eq_add_neg (log w), exp_add, exp_log hw0]
    have e4 := hGG ζ (by rwa [him]) (by rwa [him])
    simp only [intg]
    rw [e1, e2, e3, cpow_def_of_ne_zero n1, cpow_def_of_ne_zero n2, hlog, ← mul_assoc, ← mul_assoc,
      ← e4]
    have e5 : exp ((p + 2) * ζ) * exp (((p + 1 : ℝ) : ℂ) * invFlip L ζ) *
        exp ((ζ - log w + s * Real.pi * I + log (1 - exp (log w - ζ))) * p) =
        exp ((p + 1) * (Real.pi * I - L) + p * (s * Real.pi * I - log w)) *
          exp (((p + 1 : ℝ) : ℂ) * ζ) * exp (log (1 - exp (log w - ζ)) * p) := by
      rw [← exp_add, ← exp_add, ← exp_add, ← exp_add]; congr 1; simp only [invFlip]; push_cast; ring
    linear_combination G (exp ζ) * e5
  rw [ray, ray, ← integral_const_mul, ← integral_const_mul]
  have h2 := integral_sub_left_eq_self (fun x : ℝ => C₀ * intg G' (p + 1) p (exp (invFlip L (log
      w)))
      ((x : ℂ) + (Real.pi - β : ℝ) * I)) volume (-L)
  rw [← h2]
  refine integral_congr_ae (.of_forall fun x => ?_)
  simp only
  rw [← key x, show -L - x = -x - L by ring]

end MathlibExt.MedianSum
