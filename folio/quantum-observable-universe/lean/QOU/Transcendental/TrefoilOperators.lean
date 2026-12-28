import BraidKnotOctonion.TrefoilOperatorAlgebra
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# The trefoil relation for the complex transposition lifts

Archimedean step: T1 trefoil_operators_every_item (the entries are values of the complex exponential function).
-/

namespace QOU.Transcendental.TrefoilOperators

open QOU.BraidKnot.TrefoilOperators Complex

/-- `f` preserves the hermitian product. -/
def IsUnitary (f : Module.End ℂ (Fin 2 → ℂ)) : Prop := ∀ v w, ∑ i, star (f v i) * f w i = ∑ i, star (v i) * w i

theorem dg_unitary {a b : ℂ} (ha : star a * a = 1) (hb : star b * b = 1) : IsUnitary (dg a b) := fun v w => by
  simp only [Fin.sum_univ_two, dg_apply, Matrix.cons_val_zero, Matrix.cons_val_one, star_mul']
  linear_combination (star (v 0) * w 0) * ha + (star (v 1) * w 1) * hb

theorem ad_unitary {a b : ℂ} (ha : star a * a = 1) (hb : star b * b = 1) : IsUnitary (ad a b) := fun v w => by
  simp only [Fin.sum_univ_two, ad_apply, Matrix.cons_val_zero, Matrix.cons_val_one, star_mul']
  linear_combination (star (v 1) * w 1) * ha + (star (v 0) * w 0) * hb

/-- The eigenvalues of a diagonal endomorphism are its entries. -/
theorem eigen_dg (a b x : ℂ) : (∃ v : Fin 2 → ℂ, v ≠ 0 ∧ dg a b v = x • v) ↔ x = a ∨ x = b := by
  simp only [dg_apply]
  constructor
  · rintro ⟨v, hv, h⟩
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    simp at h0 h1
    by_cases v0 : v 0 = 0
    · refine Or.inr (h1.resolve_right fun v1 => hv (funext fun i => ?_)).symm
      fin_cases i <;> simp [v0, v1]
    · exact Or.inl (h0.resolve_right v0).symm
  · rintro (rfl | rfl)
    · exact ⟨![1, 0], fun h => by simpa using congrFun h 0, by ext i; fin_cases i <;> simp⟩
    · exact ⟨![0, 1], fun h => by simpa using congrFun h 1, by ext i; fin_cases i <;> simp⟩

/-- **Every item of the page.** The relations hold over every commutative ring with a unit `ζ` such that `ζ⁶ = -1`; there `α`, `s₁`, `s₂`
have the entries `ζ²`, `ζ⁻²` on the diagonal, and `ζ³`, `ζ³` and `ζ⁷`, `ζ⁻¹` off the diagonal. In the complex numbers `ζ = e^{iπ/6}`:

1. `α`, `s₁`, `s₂` are the endomorphisms of `ℂ²` with the arrays of the page,
  and lie in `SU(2)`: they preserve the hermitian product and the
   area form.
2. `s₂ = α² s₁ = α s₁ α⁻¹`, both have trace `0` and square `-1`.
3. `s₁ s₂ s₁ = s₂ s₁ s₂`, with the entries `e^{5iπ/6}` and `e^{iπ/6}` off the diagonal.
4. `α β α = β` and `β α β⁻¹ = α⁻¹`, where `β = s₁` and `β⁻¹ = -β`.
5. `s₁ s₂` is diagonal with the entries `e^{iπ/3}` and `e^{-iπ/3}`, which are its eigenvalues, and its cube is `-1`. -/
theorem trefoil_operators_every_item :
    (∀ {R : Type*} [CommRing R] (ζ : Rˣ), (ζ : R) ^ 6 = -1 → s1 ζ * s2 ζ * s1 ζ = s2 ζ * s1 ζ * s2 ζ ∧ s2 ζ = al ζ * s1 ζ * alInv ζ ∧
      s1 ζ * s1 ζ = -1 ∧ (s1 ζ * s2 ζ) ^ 3 = -1) ∧
    ∃ ζ : ℂˣ, (ζ : ℂ) = exp (Real.pi / 6 * I) ∧
      ((al ζ = dg (exp (Real.pi / 3 * I)) (exp (-(Real.pi / 3 * I))) ∧ s1 ζ = ad I I ∧
          s2 ζ = ad (exp (7 * Real.pi / 6 * I)) (exp (-(Real.pi / 6 * I)))) ∧
        (IsUnitary (al ζ) ∧ IsUnitary (s1 ζ) ∧ IsUnitary (s2 ζ)) ∧
        DetOne (al ζ) ∧ DetOne (s1 ζ) ∧ DetOne (s2 ζ)) ∧
      (al ζ * alInv ζ = 1 ∧ s2 ζ = al ζ * al ζ * s1 ζ ∧ s2 ζ = al ζ * s1 ζ * alInv ζ ∧ LinearMap.trace ℂ _ (s1 ζ) = 0 ∧ LinearMap.trace
        ℂ _ (s2 ζ) = 0 ∧
        s1 ζ * s1 ζ = -1 ∧ s2 ζ * s2 ζ = -1) ∧
      (s1 ζ * s2 ζ * s1 ζ = ad (exp (5 * Real.pi / 6 * I)) (exp (Real.pi / 6 * I)) ∧
        s2 ζ * s1 ζ * s2 ζ = ad (exp (5 * Real.pi / 6 * I)) (exp (Real.pi / 6 * I))) ∧
      (al ζ * s1 ζ * al ζ = s1 ζ ∧ s1 ζ * -s1 ζ = 1 ∧ s1 ζ * al ζ * -s1 ζ = alInv ζ) ∧
      s1 ζ * s2 ζ = dg (exp (Real.pi / 3 * I)) (exp (-(Real.pi / 3 * I))) ∧ (s1 ζ * s2 ζ) ^ 3 = -1 ∧
        ∀ x : ℂ, (∃ v : Fin 2 → ℂ, v ≠ 0 ∧ (s1 ζ * s2 ζ) v = x • v) ↔
          x = exp (Real.pi / 3 * I) ∨ x = exp (-(Real.pi / 3 * I)) := by
  refine ⟨fun ζ h => ?_, Units.mk0 _ (exp_ne_zero (Real.pi / 6 * I)), rfl, ?_⟩
  · obtain ⟨_, _, a, _, ⟨b, _⟩, ⟨c, d⟩, _, ⟨_, e⟩, _⟩ := trefoil_relations ζ h
    exact ⟨c.trans d.symm, a, b, e⟩
  generalize hz : Units.mk0 _ (exp_ne_zero (Real.pi / 6 * I)) = ζ
  have z : (ζ : ℂ) = exp (Real.pi / 6 * I) := by rw [← hz]; rfl
  have zi : ((ζ⁻¹ : ℂˣ) : ℂ) = exp (-(Real.pi / 6 * I)) := by rw [exp_neg, ← z, Units.val_inv_eq_inv_val]
  have p : ∀ n : ℕ, ((ζ ^ n : ℂˣ) : ℂ) = exp (n * (Real.pi / 6 * I)) := fun n => by rw [exp_nat_mul, ← z, Units.val_pow_eq_pow_val]
  have pi' : ∀ n : ℕ, ((ζ⁻¹ ^ n : ℂˣ) : ℂ) = exp (n * -(Real.pi / 6 * I)) := fun n => by
    rw [exp_nat_mul, ← zi, Units.val_pow_eq_pow_val]
  have h : (ζ : ℂ) ^ 6 = -1 := by
    rw [← Units.val_pow_eq_pow_val, p, ← exp_pi_mul_I]; congr 1; push_cast; ring
  have q2 : ((ζ ^ 2 : ℂˣ) : ℂ) = exp (Real.pi / 3 * I) := by rw [p]; congr 1; push_cast; ring
  have qi : ((ζ⁻¹ ^ 2 : ℂˣ) : ℂ) = exp (-(Real.pi / 3 * I)) := by rw [pi']; congr 1; push_cast; ring
  have q3 : ((ζ ^ 3 : ℂˣ) : ℂ) = I := by rw [p]; refine Eq.trans ?_ exp_pi_div_two_mul_I; congr 1; push_cast; ring
  have q5 : ((ζ ^ 5 : ℂˣ) : ℂ) = exp (5 * Real.pi / 6 * I) := by rw [p]; congr 1; push_cast; ring
  have q7 : ((ζ ^ 7 : ℂˣ) : ℂ) = exp (7 * Real.pi / 6 * I) := by rw [p]; congr 1; push_cast; ring
  obtain ⟨⟨r1, _⟩, r2, r3, ⟨r4, r5⟩, ⟨r6, r7⟩, ⟨r8, r9⟩, ⟨r10, r11, r12⟩, ⟨r13, r14⟩, r15⟩ := trefoil_relations ζ h
  rw [q5, z] at r8 r9
  rw [q2, qi] at r13
  have u : ∀ n : ℕ, star ((ζ ^ n : ℂˣ) : ℂ) * ((ζ ^ n : ℂˣ) : ℂ) = 1 ∧ star ((ζ⁻¹ ^ n : ℂˣ) : ℂ) * ((ζ⁻¹ ^ n : ℂˣ) : ℂ) = 1 := fun n => by
    have e : star (ζ : ℂ) = ((ζ⁻¹ : ℂˣ) : ℂ) := by
      rw [z, zi, star_def, ← exp_conj]; congr 1; simp [conj_ofReal, map_ofNat (starRingEnd ℂ) 6]
    have e' : star ((ζ⁻¹ : ℂˣ) : ℂ) = (ζ : ℂ) := by rw [← e, star_star]
    constructor
    · rw [Units.val_pow_eq_pow_val, star_pow, e, ← mul_pow, ζ.inv_mul, one_pow]
    · rw [Units.val_pow_eq_pow_val, star_pow, e', ← mul_pow, ζ.mul_inv, one_pow]
  have u1 : star ((ζ⁻¹ : ℂˣ) : ℂ) * ((ζ⁻¹ : ℂˣ) : ℂ) = 1 := by simpa using (u 1).2
  refine ⟨⟨⟨?_, ?_, ?_⟩, ⟨dg_unitary (u 2).1 (u 2).2, ad_unitary (u 3).1 (u 3).1, ad_unitary (u 7).1 u1⟩, r15⟩,
    ⟨r1, r2, r3, r4, r5, r6, r7⟩, ⟨r8, r9⟩, ⟨r10, r12, r11⟩, r13, r14, fun x => ?_⟩
  · rw [al, q2, qi]
  · rw [s1, q3]
  · rw [s2, q7, zi]
  · rw [r13]; exact eigen_dg _ _ x

end QOU.Transcendental.TrefoilOperators
