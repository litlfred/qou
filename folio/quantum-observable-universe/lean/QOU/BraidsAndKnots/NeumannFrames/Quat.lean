import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField
import QOU.Core.SlTwoEntries
import QOU.Core.SphereForm
import QOU.BraidsAndKnots.NeumannFrames.SameFrame

/-!
# The unitary elements of `SL(2, ℂ)` as unit quaternions

A unitary element has the rows `a, b` and `-b̄, ā`. With `a = x₀ + i x₁` and `b = x₂ + i x₃` it is a unit quaternion. Up to sign it is
given by the three quotients `xᵢ / x₀`, if `x₀ ≠ 0`.
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SphereForm QOU.Core.SlTwoForm

/-- The element is unitary. -/
def IsUnitary (g : SL2C) : Prop := g 1 0 = -star (g 0 1) ∧ g 1 1 = star (g 0 0)

/-- The coordinates of the quaternion. -/
def quat (g : SL2C) : Fin 4 → ℝ := ![(g 0 0).re, (g 0 0).im, (g 0 1).re, (g 0 1).im]

/-- The quotients `xᵢ / x₀`. -/
def gnomon (g : SL2C) : Fin 3 → ℝ := fun i => tail (quat g) i / quat g 0

theorem quat_neg (g : SL2C) : quat (-g) = -quat g := by
  funext i
  fin_cases i <;> simp [quat]

theorem gnomon_neg (g : SL2C) : gnomon (-g) = gnomon g := by
  funext i
  simp only [gnomon, quat_neg]
  fin_cases i <;> simp [tail, neg_div_neg_eq]

theorem SameFrame.gnomon {g h : SL2C} (e : SameFrame g h) : gnomon g = gnomon h := by
  rcases e with rfl | rfl
  exacts [rfl, gnomon_neg h]

theorem SameFrame.quat {g h : SL2C} (e : SameFrame g h) : quat g = quat h ∨ quat g = -quat h := by
  rcases e with rfl | rfl
  exacts [.inl rfl, .inr (quat_neg h)]

theorem IsUnitary.neg {g : SL2C} (h : IsUnitary g) : IsUnitary (-g) := by
  refine ⟨?_, ?_⟩
  · show -(g 1 0) = -star (-(g 0 1)); rw [h.1, star_neg]
  · show -(g 1 1) = star (-(g 0 0)); rw [h.2, star_neg]

theorem IsUnitary.of_sameFrame {g g' : SL2C} (h : IsUnitary g) (e : SameFrame g' g) : IsUnitary g' := by
  rcases e with rfl | rfl
  exacts [h, h.neg]

theorem IsUnitary.inv {g : SL2C} (h : IsUnitary g) : IsUnitary g⁻¹ := by
  obtain ⟨h1, h2, h3, h4⟩ := inv_entries g
  exact ⟨by rw [h3, h2, h.1, star_neg], by rw [h4, h1, h.2, star_star]⟩

theorem IsUnitary.mul {g g' : SL2C} (h : IsUnitary g) (h' : IsUnitary g') : IsUnitary (g * g') := by
  refine ⟨?_, ?_⟩ <;> rw [mul_entry, mul_entry, h.1, h.2, h'.1, h'.2] <;> simp only [star_add, star_mul', star_neg, star_star] <;> ring

theorem IsUnitary.dot_quat {g : SL2C} (h : IsUnitary g) : dot (quat g) (quat g) = 1 := by
  have h1 := sl_det g
  rw [h.1, h.2] at h1
  have h2 := congrArg Complex.re h1
  simp at h2
  simp only [dot, quat, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
  linear_combination h2

theorem IsUnitary.ext_quat {g h : SL2C} (hg : IsUnitary g) (hh : IsUnitary h) (e : quat g = quat h) : g = h := by
  have h0 : g 0 0 = h 0 0 := Complex.ext (congrFun e 0) (congrFun e 1)
  have h1 : g 0 1 = h 0 1 := Complex.ext (congrFun e 2) (congrFun e 3)
  refine sl_ext fun i j => ?_
  fin_cases i <;> fin_cases j
  exacts [h0, h1, by show g 1 0 = h 1 0; rw [hg.1, hh.1, h1], by show g 1 1 = h 1 1; rw [hg.2, hh.2, h0]]

theorem IsUnitary.one : IsUnitary (1 : SL2C) := ⟨by simp, by simp⟩

theorem quat_one : quat (1 : SL2C) = ![1, 0, 0, 0] := by simp [quat]

/-- `x₀² (1 + |y|²) = 1` for the quotients `y`. -/
theorem IsUnitary.gnomon_sq {g : SL2C} (h : IsUnitary g) (h0 : quat g 0 ≠ 0) :
    quat g 0 ^ 2 * (1 + (Neumann.gnomon g 0 ^ 2 + Neumann.gnomon g 1 ^ 2 + Neumann.gnomon g 2 ^ 2)) = 1 := by
  have h1 := h.dot_quat
  simp only [dot] at h1
  simp only [Neumann.gnomon, tail, vec_zero, vec_one, vec_two]
  have h2 := pow_ne_zero 2 h0
  rw [mul_add, mul_add, mul_add, div_pow, div_pow, div_pow, mul_div_cancel₀ _ h2, mul_div_cancel₀ _ h2, mul_div_cancel₀ _ h2]
  linear_combination h1

/-- Two unitary elements with the same quotients agree up to sign. -/
theorem IsUnitary.sameFrame_of_gnomon {g h : SL2C} (hg : IsUnitary g) (hh : IsUnitary h) (g0 : quat g 0 ≠ 0) (h0 : quat h 0 ≠ 0)
    (e : Neumann.gnomon g = Neumann.gnomon h) : SameFrame g h := by
  have e1 := hg.gnomon_sq g0
  have e2 := hh.gnomon_sq h0
  rw [e] at e1
  have hc : (1 + (Neumann.gnomon h 0 ^ 2 + Neumann.gnomon h 1 ^ 2 + Neumann.gnomon h 2 ^ 2)) ≠ 0 := fun h => by
    rw [h, mul_zero] at e2; exact zero_ne_one e2
  have e3 : quat g 0 ^ 2 = quat h 0 ^ 2 := mul_right_cancel₀ hc (e1.trans e2.symm)
  have e4 : ∀ i : Fin 3, tail (quat g) i * quat h 0 = tail (quat h) i * quat g 0 := fun i =>
    (div_eq_div_iff g0 h0).1 (congrFun e i)
  have hsplit : ∀ x : Fin 4 → ℝ, x = ![x 0, tail x 0, tail x 1, tail x 2] := fun x => by
    funext i; fin_cases i <;> rfl
  rcases sq_eq_sq_iff_eq_or_eq_neg.1 e3 with h1 | h1
  · refine .inl (hg.ext_quat hh ?_)
    have h2 : ∀ i, tail (quat g) i = tail (quat h) i := fun i => mul_right_cancel₀ h0 (by rw [e4, h1])
    rw [hsplit (quat g), hsplit (quat h), h1, h2, h2, h2]
  · refine .inr (hg.ext_quat hh.neg ?_)
    have h2 : ∀ i, tail (quat g) i = -tail (quat h) i := fun i => mul_right_cancel₀ h0 (by rw [e4, h1]; ring)
    rw [quat_neg, hsplit (quat g), hsplit (quat h), h1, h2, h2, h2]
    funext i; fin_cases i <;> rfl

/-- The unitary element with given coordinates. -/
theorem exists_quat {x : Fin 4 → ℝ} (h : dot x x = 1) : ∃ g, IsUnitary g ∧ quat g = x := by
  have h1 : (x 0 + x 1 * Complex.I : ℂ) * star (x 0 + x 1 * Complex.I : ℂ) -
      (x 2 + x 3 * Complex.I : ℂ) * -star (x 2 + x 3 * Complex.I : ℂ) = 1 := by
    simp only [dot] at h
    have h2 : (x 0 * x 0 + x 1 * x 1 + x 2 * x 2 + x 3 * x 3 : ℂ) = 1 := by exact_mod_cast h
    simp only [star_add, star_mul', Complex.star_def, Complex.conj_ofReal, Complex.conj_I]
    linear_combination h2 - (x 1 * x 1 + x 3 * x 3 : ℂ) * Complex.I_sq
  obtain ⟨e1, e2, e3, e4⟩ := slMk_entries _ _ _ _ h1
  refine ⟨slMk _ _ _ _ h1, ⟨by rw [e3, e2], by rw [e4, e1]⟩, ?_⟩
  have hre : ∀ a b : ℝ, (a + b * Complex.I : ℂ).re = a := fun a b => by simp
  have him : ∀ a b : ℝ, (a + b * Complex.I : ℂ).im = b := fun a b => by simp
  simp only [quat, e1, e2, hre, him]
  funext i
  fin_cases i <;> rfl

end QOU.HyperbolicVolume.Neumann
