import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.ExistsIsFundSol
import Mathlib.Analysis.SpecialFunctions.Exponential
import QOU.BraidsAndKnots.TitsLift

/-!
# Conjugation by the exponential of a root vector

If `[y, u] = z`, `[y, z] = 2w` and `[y, w] = 0`, then `exp(y) u = (u + z + w) exp(y)`: both
`exp(ty) u` and `(u + tz + t²w) exp(ty)` solve `U' = y U` with initial value `u`.

For `x_ab` with the `𝔤𝔩_n` commutation relations this applies to `y = ± x_ij`, and makes the units
`exp(x_ij)` `RootUnits` (`expRootUnits`). No integrability assumption is needed: the exponential
converges in every Banach algebra.

Archimedean step: T3 `exp_mul_of_brackets` (uniqueness for the linear equation `U' = y U`).
-/

set_option autoImplicit false

open Set

namespace QOU.BraidsAndKnots.CasimirFlatness

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

/-- `ℚ`-scalars by restriction from `ℂ` (needed by `NormedSpace.exp_add_of_commute` in Mathlib 2026). -/
noncomputable local instance : NormedAlgebra ℚ A := NormedAlgebra.restrictScalars ℚ ℂ A

theorem exp_mul_of_brackets {y u z w : A} (h1 : y * u = u * y + z) (h2 : y * z = z * y + 2 * w)
    (h3 : y * w = w * y) :
    NormedSpace.exp y * u = (u + z + w) * NormedSpace.exp y := by
  have he : ∀ t : ℝ, HasDerivAt (fun s : ℝ => NormedSpace.exp ((s : ℂ) • y))
      (y * NormedSpace.exp ((t : ℂ) • y)) t := fun t => by
    simpa [Function.comp_def, Pi.mul_def, Pi.add_def, Pi.sub_def, Pi.neg_def, Pi.smul_def] using (hasDerivAt_exp_smul_const' (𝕂 := ℂ) y (t : ℂ)).scomp t Complex.ofRealCLM.hasDerivAt
  have hp : ∀ t : ℝ, HasDerivAt (fun s : ℝ => u + (s : ℂ) • z + ((s : ℂ) ^ 2) • w)
      (z + (2 * (t : ℂ)) • w) t := fun t => by
    have a1 : HasDerivAt (fun s : ℝ => (s : ℂ)) 1 t := Complex.ofRealCLM.hasDerivAt
    have a2 : HasDerivAt (fun s : ℝ => (s : ℂ) ^ 2) (2 * (t : ℂ)) t := by simpa using a1.fun_pow 2
    simpa using ((a1.smul_const z).const_add u).fun_add (a2.smul_const w)
  have h := KZHolonomy.linear_eqOn_of_hasDerivWithinAt (X := fun _ => y) continuousOn_const
    (W := fun t : ℝ => NormedSpace.exp ((t : ℂ) • y) * u)
    (W' := fun t : ℝ => (u + (t : ℂ) • z + ((t : ℂ) ^ 2) • w) * NormedSpace.exp ((t : ℂ) • y))
    (fun t _ => (((he t).mul_const u).congr_deriv (mul_assoc _ _ _)).hasDerivWithinAt)
    (fun t _ => (((hp t).mul (he t)).congr_deriv (by
      rw [← mul_assoc, ← mul_assoc, ← add_mul]
      congr 1
      rw [add_mul, add_mul, mul_add, mul_add, h1, smul_mul_assoc, smul_mul_assoc, mul_smul_comm,
        mul_smul_comm, h2, h3, smul_add, two_mul w, smul_add, two_mul (t : ℂ), add_smul]
      abel)).hasDerivWithinAt)
    (by simp)
  simpa using h ⟨zero_le_one, le_rfl⟩

/-- The units `exp(x_ij)`. -/
noncomputable def expRootUnits {ι : Type*} [DecidableEq ι] {x : ι → ι → A} (hx : GLRelations x) :
    RootUnits x :=
  have hc : ∀ y : A, NormedSpace.exp y * NormedSpace.exp (-y) = 1 := fun y => by
    rw [← NormedSpace.exp_add_of_commute (Commute.refl y).neg_right, add_neg_cancel,
      NormedSpace.exp_zero]
  have key : ∀ {i j}, i ≠ j → ∀ a b (z : A),
      z = (if a = j then x i b else 0) - (if b = i then x a j else 0) →
      x i j * x a b = x a b * x i j + z ∧
      x i j * z = z * x i j + 2 * -(if a = j ∧ b = i then x i j else 0) ∧
      x i j * -(if a = j ∧ b = i then x i j else 0) =
        -(if a = j ∧ b = i then x i j else 0) * x i j := fun {i j} hij a b z hz => by
    have h : ∀ k l, x i j * x k l = x k l * x i j +
        ((if k = j then x i l else 0) - (if l = i then x k j else 0)) := fun k l => by
      simp only [sub_eq_iff_eq_add'.1 (hx i j k l), @eq_comm _ j k]
    refine ⟨by rw [h, hz], ?_, ?_⟩
    · subst hz
      by_cases ha : a = j <;> by_cases hb : b = i <;>
        simp [ha, hb, mul_sub, sub_mul, h, hij, hij.symm, two_mul] <;> try abel
    · split_ifs <;> simp
  { E := fun i j => ⟨NormedSpace.exp (x i j), NormedSpace.exp (-x i j), hc _, by
      simpa using hc (-x i j)⟩
    conj := fun {i j} hij a b => by
      obtain ⟨h1, h2, h3⟩ := key hij a b _ rfl
      refine (exp_mul_of_brackets h1 h2 h3).trans ?_
      congr 1; abel
    conj_inv := fun {i j} hij a b => by
      obtain ⟨h1, h2, h3⟩ := key hij a b _ rfl
      refine (exp_mul_of_brackets (y := -x i j) (u := x a b)
        (z := -((if a = j then x i b else 0) - (if b = i then x a j else 0)))
        (w := -(if a = j ∧ b = i then x i j else 0)) ?_ ?_ ?_).trans ?_
      · rw [neg_mul, h1]; noncomm_ring
      · rw [neg_mul_neg, h2]; noncomm_ring
      · rw [neg_mul, h3]; noncomm_ring
      · congr 1; abel
    carry := fun {i j k l u} h => by
      refine Units.ext ?_
      show (u : A) * NormedSpace.exp (x i j) = NormedSpace.exp (x k l) * u
      rw [← Units.mul_inv_eq_iff_eq_mul, ← NormedSpace.exp_units_conj,
        (Units.mul_inv_eq_iff_eq_mul _).2 h] }

end QOU.BraidsAndKnots.CasimirFlatness
