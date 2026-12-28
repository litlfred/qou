import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic.LinearCombination

/-!
# The trefoil braid relation in the binary dihedral group

`ζ` is a unit with `ζ⁶ = -1` of a commutative ring; for the complex numbers `ζ = e^{iπ/6}` and `ζ³ = i`. The two transposition lifts
have the entries `ζ³`, `ζ³` and `ζ⁷`, `ζ⁻¹` off the diagonal.
-/

namespace QOU.BraidKnot.TrefoilOperators

open scoped TensorProduct

variable {R : Type*} [CommRing R]

/-- The endomorphism `(v₀, v₁) ↦ (a v₀, b v₁)`, with `a`, `b` on the diagonal. -/
def dg (a b : R) : Module.End R (Fin 2 → R) where
  toFun v := ![a * v 0, b * v 1]
  map_add' v w := by ext i; fin_cases i <;> simp [mul_add]
  map_smul' r v := by ext i; fin_cases i <;> simp [mul_left_comm]

/-- The endomorphism `(v₀, v₁) ↦ (a v₁, b v₀)`, with `a` above and `b` below the diagonal. -/
def ad (a b : R) : Module.End R (Fin 2 → R) where
  toFun v := ![a * v 1, b * v 0]
  map_add' v w := by ext i; fin_cases i <;> simp [mul_add]
  map_smul' r v := by ext i; fin_cases i <;> simp [mul_left_comm]

theorem dg_apply (a b : R) (v : Fin 2 → R) : dg a b v = ![a * v 0, b * v 1] := rfl
theorem ad_apply (a b : R) (v : Fin 2 → R) : ad a b v = ![a * v 1, b * v 0] := rfl

theorem dg_dg (a b c d : R) : dg a b * dg c d = dg (a * c) (b * d) :=
  LinearMap.ext fun v => by simp [dg_apply, mul_assoc]
theorem dg_ad (a b c d : R) : dg a b * ad c d = ad (a * c) (b * d) :=
  LinearMap.ext fun v => by simp [dg_apply, ad_apply, mul_assoc]
theorem ad_dg (a b c d : R) : ad a b * dg c d = ad (a * d) (b * c) :=
  LinearMap.ext fun v => by simp [dg_apply, ad_apply, mul_assoc]
theorem ad_ad (a b c d : R) : ad a b * ad c d = dg (a * d) (b * c) :=
  LinearMap.ext fun v => by simp [dg_apply, ad_apply, mul_assoc]
theorem dg_one : dg (1 : R) 1 = 1 := LinearMap.ext fun v => by ext i; fin_cases i <;> simp [dg_apply]
theorem dg_neg_one : dg (-1 : R) (-1) = -1 := LinearMap.ext fun v => by ext i; fin_cases i <;> simp [dg_apply]

/-- The trace of `v ↦ f v • x` is `f x`. -/
theorem trace_smulRight (f : (Fin 2 → R) →ₗ[R] R) (x : Fin 2 → R) : LinearMap.trace R _ (f.smulRight x) = f x := by
  rw [show f.smulRight x = dualTensorHom R _ _ (f ⊗ₜ[R] x) from LinearMap.ext fun v => by simp, LinearMap.trace_eq_contract_apply]
  simp

theorem ad_trace (a b : R) : LinearMap.trace R _ (ad a b) = 0 := by
  have h : ad a b = (LinearMap.proj 1).smulRight ![a, 0] + (LinearMap.proj 0).smulRight ![0, b] :=
    LinearMap.ext fun v => by ext i; fin_cases i <;> simp [ad_apply, mul_comm]
  rw [h, map_add, trace_smulRight, trace_smulRight]; simp

/-- The area form; an endomorphism has determinant `d` when it multiplies this form by `d`. -/
def area (v w : Fin 2 → R) : R := v 0 * w 1 - v 1 * w 0

/-- `f` has determinant `1`. -/
def DetOne (f : Module.End R (Fin 2 → R)) : Prop := ∀ v w, area (f v) (f w) = area v w

theorem dg_det {a b : R} (h : a * b = 1) : DetOne (dg a b) := fun v w => by
  simp only [area, dg_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
  linear_combination (v 0 * w 1 - v 1 * w 0) * h
theorem ad_det {a b : R} (h : a * b = -1) : DetOne (ad a b) := fun v w => by
  simp only [area, ad_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
  linear_combination (v 1 * w 0 - v 0 * w 1) * h

/-- The lift `α` of the 3-cycle, and its inverse. -/
def al (ζ : Rˣ) : Module.End R (Fin 2 → R) := dg ↑(ζ ^ 2) ↑(ζ⁻¹ ^ 2)
def alInv (ζ : Rˣ) : Module.End R (Fin 2 → R) := dg ↑(ζ⁻¹ ^ 2) ↑(ζ ^ 2)
/-- The lift `s₁ = β` of a transposition. -/
def s1 (ζ : Rˣ) : Module.End R (Fin 2 → R) := ad ↑(ζ ^ 3) ↑(ζ ^ 3)
/-- The second lift, with its entries as displayed. -/
def s2 (ζ : Rˣ) : Module.End R (Fin 2 → R) := ad ↑(ζ ^ 7) ↑ζ⁻¹

/-- The relations of the page, over every commutative ring with a unit `ζ` such that `ζ⁶ = -1`. -/
theorem trefoil_relations (ζ : Rˣ) (h : (ζ : R) ^ 6 = -1) :
    (al ζ * alInv ζ = 1 ∧ alInv ζ * al ζ = 1) ∧ s2 ζ = al ζ * al ζ * s1 ζ ∧ s2 ζ = al ζ * s1 ζ * alInv ζ ∧
    (LinearMap.trace R _ (s1 ζ) = 0 ∧ LinearMap.trace R _ (s2 ζ) = 0) ∧ (s1 ζ * s1 ζ = -1 ∧ s2 ζ * s2 ζ = -1) ∧
    (s1 ζ * s2 ζ * s1 ζ = ad ↑(ζ ^ 5) ↑ζ ∧ s2 ζ * s1 ζ * s2 ζ = ad ↑(ζ ^ 5) ↑ζ) ∧
    (al ζ * s1 ζ * al ζ = s1 ζ ∧ s1 ζ * al ζ * -s1 ζ = alInv ζ ∧ s1 ζ * -s1 ζ = 1) ∧
    (s1 ζ * s2 ζ = dg ↑(ζ ^ 2) ↑(ζ⁻¹ ^ 2) ∧ (s1 ζ * s2 ζ) ^ 3 = -1) ∧
    (DetOne (al ζ) ∧ DetOne (s1 ζ) ∧ DetOne (s2 ζ)) := by
  have k : (ζ : R) * ↑ζ⁻¹ = 1 := ζ.mul_inv
  have v : (↑ζ⁻¹ : R) = -(ζ : R) ^ 5 := by linear_combination (↑ζ⁻¹ : R) * h - (ζ : R) ^ 5 * k
  have neg : -s1 ζ = ad (-↑(ζ ^ 3)) (-↑(ζ ^ 3)) := by refine LinearMap.ext fun v => ?_; ext i; fin_cases i <;> simp [s1, ad_apply]
  have c : ∀ a b a' b' : R, a = a' → b = b' → dg a b = dg a' b' := by rintro a b _ _ rfl rfl; rfl
  have d : ∀ a b a' b' : R, a = a' → b = b' → ad a b = ad a' b' := by rintro a b _ _ rfl rfl; rfl
  have e1 : (1 : Module.End R (Fin 2 → R)) = dg 1 1 := dg_one.symm
  have e2 : (-1 : Module.End R (Fin 2 → R)) = dg (-1) (-1) := dg_neg_one.symm
  refine ⟨⟨?_, ?_⟩, ?_, ?_, ⟨ad_trace _ _, ad_trace _ _⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩, dg_det ?_, ad_det ?_, ad_det ?_⟩ <;>
    (try rw [neg]) <;> (try rw [e2]) <;> (try rw [e1]) <;>
    simp only [al, alInv, s1, s2, pow_three (_ : Module.End R (Fin 2 → R)), dg_dg, dg_ad, ad_dg, ad_ad, Units.val_pow_eq_pow_val, v] <;>
    first | (apply c <;> grind) | (apply d <;> grind) | grind

end QOU.BraidKnot.TrefoilOperators
