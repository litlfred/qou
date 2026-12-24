import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation.SqImNeZero

/-!
# norm exp sub one

One step of `JonesRepresentation.lean`.

Archimedean step: T3 `norm_exp_sub_one`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

section Jones

variable {r : ℕ}

/-- The unitary Jones representation at `q`: on each summand the braid generator has the eigenvalues
`q` and `-q⁻¹`. -/
noncomputable def jonesBraiding (hr : 3 ≤ r) {q : ℂ} (hq : IsRoot r q) :
    Braiding (Fin (r - 1)) where
  toData := pathData hr
  real a := Complex.conj_ofReal _
  δ_ne := Complex.ofReal_ne_zero.2 (mul_pos two_pos (cos_pos hr)).ne'
  a := q
  b := -q⁻¹
  ha := star_mul_of_isRoot hq
  hb := by
    have h := star_mul_of_isRoot hq
    rw [star_neg, star_inv₀, neg_mul_neg, ← mul_inv, h, inv_one]
  hab h := by
    have h0 : q ≠ 0 := fun h0 => by have := norm_of_isRoot hq; rw [h0, norm_zero] at this; norm_num at this
    have : q ^ 2 = -1 := by
      field_simp at h; linear_combination h
    exact sq_im_ne_zero hr hq (by rw [this]; simp)
  hab' h := by
    have h0 : q ≠ 0 := fun h0 => by have := norm_of_isRoot hq; rw [h0, norm_zero] at this; norm_num at this
    have : q ^ 2 = 1 := by
      rw [neg_neg] at h; field_simp at h; linear_combination h
    exact sq_im_ne_zero hr hq (by rw [this]; simp)
  nontriv n := by
    have hne : ∀ c : Fin (r - 1), c.val ≤ n → (n + c.val) % 2 = 0 →
        Nontrivial (Lev (pathData hr) n) := fun c h1 h2 => by
      obtain ⟨p⟩ := nonempty_P (D := pathData hr) (fun _ _ => Iff.rfl) rfl (by omega) n c h1 h2
      refine (toAlg (pathData hr) n).toEquiv.nontrivial_congr.2 ⟨1, 0, fun h => ?_⟩
      have := congrFun (congrArg (fun X : Alg (pathData hr) n => X c 1) h) p
      exact one_ne_zero (α := ℂ) this
    by_cases h : n % 2 = 0
    · exact hne ⟨0, by omega⟩ (by simp) (by simpa using h)
    · exact hne ⟨1, by omega⟩ (by simp; omega) (by simp; omega)

theorem norm_exp_sub_one (x : ℝ) : ‖Complex.exp (Complex.I * x) - 1‖ = ‖2 * Real.sin (x / 2)‖ := by
  have : Complex.exp (Complex.I * x) - 1 =
      Complex.exp ((x / 2 : ℝ) * Complex.I) * (((2 * Real.sin (x / 2) : ℝ) : ℂ) * Complex.I) := by
    have h : Complex.exp (Complex.I * x) = Complex.exp ((x / 2 : ℝ) * Complex.I) *
        Complex.exp ((x / 2 : ℝ) * Complex.I) := by
      rw [← Complex.exp_add]; congr 1; push_cast; ring
    have h1 := Complex.sin_sq_add_cos_sq ((x / 2 : ℝ) : ℂ)
    rw [h, Complex.exp_mul_I]
    push_cast at h1 ⊢
    linear_combination h1 - Complex.sin (x / 2) ^ 2 * Complex.I_sq
  rw [this, norm_mul, norm_mul, Complex.norm_exp_ofReal_mul_I, Complex.norm_I, one_mul, mul_one,
    Complex.norm_real]

end Jones

end QOU.PathTower
