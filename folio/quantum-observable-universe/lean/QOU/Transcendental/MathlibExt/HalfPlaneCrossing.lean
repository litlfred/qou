import QOU.Transcendental.MathlibExt.SquareLog
import QOU.Transcendental.MathlibExt.HalfPlaneLog

/-!
# Two paths in a half plane with interlaced ends meet

Let `γ` and `δ` be paths in the closed upper half plane, `γ` from `a` to `c` and `δ` from `b` to `d`,
with `a < b < c < d` on the boundary line. Then `γ` and `δ` meet (`exists_eq_of_interlaced`). This is
the topological fact behind the signs of the minors of the response matrix of a circular planar
network.

Proof. Otherwise `γ s - δ t` is a function without zeros on the square, so it has a continuous
logarithm. On each side of the square its values lie in a closed half plane, so the change of the
logarithm there is a difference of principal logarithms. The imaginary part changes by `-2π` along two
sides from `(0, 0)` to `(1, 1)` and by `0` along the two others.

Archimedean step: T3 `MathlibExt.SquareLog.exists_eq_of_interlaced`.
-/

namespace MathlibExt.SquareLog

open unitInterval

/-- **Two paths in a half plane with interlaced ends meet.** -/
theorem exists_eq_of_interlaced {γ δ : I → ℝ × ℝ} (hγ : Continuous γ) (hδ : Continuous δ)
    (hγ0 : ∀ s, 0 ≤ (γ s).2) (hδ0 : ∀ t, 0 ≤ (δ t).2) {a b c d : ℝ} (hab : a < b) (hbc : b < c)
    (hcd : c < d) (h1 : γ 0 = (a, 0)) (h2 : γ 1 = (c, 0)) (h3 : δ 0 = (b, 0)) (h4 : δ 1 = (d, 0)) :
    ∃ s t, γ s = δ t := by
  by_contra hn
  push_neg at hn
  let F : I × I → ℂ := fun p => ⟨(γ p.1).1 - (δ p.2).1, (γ p.1).2 - (δ p.2).2⟩
  have hF : Continuous F := by
    have h5 : F = fun p => (((γ p.1).1 - (δ p.2).1 : ℝ) : ℂ)
        + (((γ p.1).2 - (δ p.2).2 : ℝ) : ℂ) * Complex.I := by
      funext p; exact (Complex.mk_eq_add_mul_I _ _)
    rw [h5]
    fun_prop
  have hF0 : ∀ p, F p ≠ 0 := fun p h => hn p.1 p.2 (Prod.ext
    (sub_eq_zero.mp (congrArg Complex.re h)) (sub_eq_zero.mp (congrArg Complex.im h)))
  obtain ⟨G, hG, hGF⟩ := exists_exp_eq hF hF0
  -- the values at the corners
  have c00 : F (0, 0) = ((a - b : ℝ) : ℂ) := Complex.ext (by simp [F, h1, h3]) (by simp [F, h1, h3])
  have c10 : F (1, 0) = ((c - b : ℝ) : ℂ) := Complex.ext (by simp [F, h2, h3]) (by simp [F, h2, h3])
  have c01 : F (0, 1) = ((a - d : ℝ) : ℂ) := Complex.ext (by simp [F, h1, h4]) (by simp [F, h1, h4])
  have c11 : F (1, 1) = ((c - d : ℝ) : ℂ) := Complex.ext (by simp [F, h2, h4]) (by simp [F, h2, h4])
  have hI : Complex.I ≠ 0 := Complex.I_ne_zero
  have e1 := sub_eq_log_sub (f := fun s => F (s, 0)) (g := fun s => G (s, 0))
    (hG.comp (continuous_id.prodMk continuous_const)) (fun s => hGF _) (neg_ne_zero.mpr hI)
    fun s => by simpa [F, h3] using hγ0 s
  have e2 := sub_eq_log_sub (f := fun t => F (1, t)) (g := fun t => G (1, t))
    (hG.comp (continuous_const.prodMk continuous_id)) (fun s => hGF _) hI
    fun t => by simpa [F, h2] using hδ0 t
  have e3 := sub_eq_log_sub (f := fun t => F (0, t)) (g := fun t => G (0, t))
    (hG.comp (continuous_const.prodMk continuous_id)) (fun s => hGF _) hI
    fun t => by simpa [F, h1] using hδ0 t
  have e4 := sub_eq_log_sub (f := fun s => F (s, 1)) (g := fun s => G (s, 1))
    (hG.comp (continuous_id.prodMk continuous_const)) (fun s => hGF _) (neg_ne_zero.mpr hI)
    fun s => by simpa [F, h4] using hγ0 s
  simp only [c00, c10, c01, c11] at e1 e2 e3 e4
  -- the arguments
  have pos : ∀ x : ℝ, 0 < x → (Complex.log (Complex.I * x)).im = Real.pi / 2 ∧
      (Complex.log (-Complex.I * x)).im = -(Real.pi / 2) := fun x hx => by
    rw [Complex.log_im, Complex.log_im, mul_comm, Complex.arg_real_mul _ hx, mul_comm,
      Complex.arg_real_mul _ hx, Complex.arg_I, Complex.arg_neg_I]
    exact ⟨rfl, rfl⟩
  have neg : ∀ x : ℝ, x < 0 → (Complex.log (Complex.I * x)).im = -(Real.pi / 2) ∧
      (Complex.log (-Complex.I * x)).im = Real.pi / 2 := fun x hx => by
    have h5 := pos (-x) (neg_pos.mpr hx)
    rw [Complex.ofReal_neg, mul_neg, mul_neg, neg_mul, neg_neg] at h5
    rw [← neg_mul] at h5
    exact ⟨h5.2, h5.1⟩
  have f1 := congrArg Complex.im e1
  have f2 := congrArg Complex.im e2
  have f3 := congrArg Complex.im e3
  have f4 := congrArg Complex.im e4
  simp only [Complex.sub_im] at f1 f2 f3 f4
  rw [(pos _ (sub_pos.mpr hbc)).2, (neg _ (sub_neg.mpr hab)).2] at f1
  rw [(pos _ (sub_pos.mpr hbc)).1, (neg _ (sub_neg.mpr hcd)).1] at f2
  rw [(neg _ (sub_neg.mpr hab)).1, (neg _ (sub_neg.mpr (hab.trans (hbc.trans hcd)))).1] at f3
  rw [(neg _ (sub_neg.mpr hcd)).2, (neg _ (sub_neg.mpr (hab.trans (hbc.trans hcd)))).2] at f4
  linarith [Real.pi_pos]

end MathlibExt.SquareLog
