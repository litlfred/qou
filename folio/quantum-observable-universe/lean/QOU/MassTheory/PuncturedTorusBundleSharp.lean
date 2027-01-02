import QOU.MassTheory.PuncturedTorusBundleClass
import Mathlib.Algebra.DualNumber
import Mathlib.NumberTheory.Padics.PadicVal.Basic

/-!
# The factor `2` is needed for the bundle `R⁴L` over `ℚ`

`PuncturedTorusBundleClass.two_smul_mem_blochGroup` puts twice the class of every solution of the gluing rows
of `RᵃL` in the Bloch group. Here is a solution over `ℚ` for `a = 4` whose class itself is not in it
(`exists_not_mem_blochGroup`): the shapes `1/2, 2, 1/2, 2, 2`.

Its image under `δ[z] = z ∧ (1 − z)` is `3 · (2 ∧ (−1)) = 2 ∧ (−1)`. To see that this is not zero, map a
rational unit `x` to `σ(x) ε₁ + v(x) ε₂`, with the sign `σ` and the power of two `v`, both modulo `2`. The
target is the commutative ring of characteristic `2` with `ε₁² = ε₂² = 0`. Squares of these images are zero,
so the map extends to the exterior algebra, and `2 ∧ (−1)` goes to `ε₁ ε₂`.

-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-/

set_option autoImplicit false

namespace QOU.Archimedean.PuncturedTorusBundleSharp

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NeumannZagierBloch

noncomputable section

/-- The sign of a rational unit, modulo `2`. -/
def sign : Additive ℚˣ →+ ZMod 2 :=
  AddMonoidHom.mk' (fun x => if (x.toMul : ℚ) < 0 then 1 else 0) fun x y => by
    have hx : (x.toMul : ℚ) ≠ 0 := Units.ne_zero _
    have hy : (y.toMul : ℚ) ≠ 0 := Units.ne_zero _
    rw [toMul_add, Units.val_mul]
    rcases lt_or_gt_of_ne hx with h | h <;> rcases lt_or_gt_of_ne hy with h' | h'
    · rw [ite_eq_right (mul_pos_of_neg_of_neg h h').not_gt, ite_eq_left h, ite_eq_left h']; decide
    · rw [ite_eq_left (mul_neg_of_neg_of_pos h h'), ite_eq_left h, ite_eq_right h'.not_gt]; decide
    · rw [ite_eq_left (mul_neg_of_pos_of_neg h h'), ite_eq_right h.not_gt, ite_eq_left h']; decide
    · rw [ite_eq_right (mul_pos h h').not_gt, ite_eq_right h.not_gt, ite_eq_right h'.not_gt]; decide

/-- The power of two in a rational unit, modulo `2`. -/
def val : Additive ℚˣ →+ ZMod 2 :=
  AddMonoidHom.mk' (fun x => (padicValRat 2 (x.toMul : ℚ) : ZMod 2)) fun x y => by
    rw [toMul_add, Units.val_mul, padicValRat.mul (Units.ne_zero _) (Units.ne_zero _), Int.cast_add]

/-- The ring `𝔽₂[ε₁, ε₂]` with `ε₁² = ε₂² = 0`. -/
abbrev T : Type := DualNumber (DualNumber (ZMod 2))

instance : DecidableEq T := inferInstanceAs (DecidableEq ((ZMod 2 × ZMod 2) × ZMod 2 × ZMod 2))

/-- The element `s ε₁ + v ε₂`. -/
def pt (s v : ZMod 2) : T := ((0, s), (v, 0))

/-- The map `x ↦ σ(x) ε₁ + v(x) ε₂`. -/
def detect : Additive ℚˣ →+ T :=
  AddMonoidHom.mk' (fun x => pt (sign x) (val x)) fun x y => by
    rw [map_add, map_add]
    generalize sign x = a, sign y = b, val x = c, val y = d
    revert a b c d
    decide

theorem detect_sq (x : Additive ℚˣ) : detect.toIntLinearMap x * detect.toIntLinearMap x = 0 := by
  change pt (sign x) (val x) * pt (sign x) (val x) = 0
  generalize sign x = a, val x = b
  revert a b
  decide

/-- The extension of `detect` to the exterior algebra. -/
def detectAlg : ExteriorAlgebra ℤ (Additive ℚˣ) →ₐ[ℤ] T :=
  ExteriorAlgebra.lift ℤ ⟨detect.toIntLinearMap, detect_sq⟩

theorem detectAlg_wedge (x y : Additive ℚˣ) : detectAlg (wedge ℚ x y) = detect x * detect y := by
  rw [wedge_apply, map_mul, detectAlg, ExteriorAlgebra.lift_ι_apply, ExteriorAlgebra.lift_ι_apply]
  rfl

/-- The unit `2`. -/
def two : ℚˣ := Units.mk0 2 (by norm_num)

theorem detect_two : detect (Additive.ofMul two) = pt 0 1 := by
  have h1 : sign (Additive.ofMul two) = 0 := by
    change (if (2 : ℚ) < 0 then (1 : ZMod 2) else 0) = 0
    norm_num
  have h2 : val (Additive.ofMul two) = 1 := by
    change ((padicValRat 2 (2 : ℚ) : ℤ) : ZMod 2) = 1
    rw [show (2 : ℚ) = ((2 : ℕ) : ℚ) by norm_num, padicValRat.self (by norm_num), Int.cast_one]
  change pt _ _ = _
  rw [h1, h2]

theorem detect_neg_one : detect (Additive.ofMul (-1)) = pt 1 0 := by
  have h1 : sign (Additive.ofMul (-1)) = 1 := by
    change (if (-1 : ℚ) < 0 then (1 : ZMod 2) else 0) = 1
    norm_num
  have h2 : val (Additive.ofMul (-1)) = 0 := by
    change ((padicValRat 2 (-1 : ℚ) : ℤ) : ZMod 2) = 0
    rw [padicValRat.neg, padicValRat.one, Int.cast_zero]
  change pt _ _ = _
  rw [h1, h2]

/-- **The solution `1/2, 2, 1/2, 2, 2`** of the gluing rows of `R⁴L`. -/
def solution : NZSolution ℚ (Fin (4 + 1)) (raA 4) (raB 4) where
  w := ![two⁻¹, two, two⁻¹, two, two]
  w' := ![two⁻¹, -1, two⁻¹, -1, -1]
  hw' i := by
    fin_cases i
    all_goals first
      | (change ((two⁻¹ : ℚˣ) : ℚ) = 1 - ((two⁻¹ : ℚˣ) : ℚ)
         rw [Units.val_inv_eq_inv_val]; change (2 : ℚ)⁻¹ = 1 - 2⁻¹; norm_num)
      | (change (-1 : ℚ) = 1 - 2; norm_num)
  rows k := by
    rw [show (∏ j, _ : ℚˣ) = _ from Fin.prod_univ_five _]
    fin_cases k <;> simp [raA, raB, ind] <;> group

/-- **The factor `2` cannot be removed.** The rows of `R⁴L` have a solution over `ℚ` whose class is not in the
Bloch group. -/
theorem exists_not_mem_blochGroup :
    ∃ s : NZSolution ℚ (Fin (4 + 1)) (raA 4) (raB 4), nzClass s ∉ BlochGroup ℚ := by
  refine ⟨solution, fun h => ?_⟩
  rw [BlochGroup, AddMonoidHom.mem_ker] at h
  have h1 : deltaP (wedge ℚ) wedge_antisymm (nzClass solution) =
      ∑ i, wedge ℚ (Additive.ofMul (solution.w i)) (Additive.ofMul (solution.w' i)) := by
    change delta (wedge ℚ) (∑ i, gen (solution.w i : ℚ)) = _
    rw [map_sum]
    exact Finset.sum_congr rfl fun i _ => by
      rw [delta_gen _ (solution.w i).isUnit (solution.hw' i ▸ (solution.w' i).isUnit), ← solution.hw' i,
        u_units, u_units]
  have h2 := congrArg detectAlg (h1.symm.trans h)
  rw [map_sum, map_zero] at h2
  simp only [detectAlg_wedge] at h2
  rw [show (∑ i, _ : T) = _ from Fin.sum_univ_five _] at h2
  have hi : detect (Additive.ofMul two⁻¹) * detect (Additive.ofMul two⁻¹) = 0 := detect_sq _
  have h3 : detect (Additive.ofMul two⁻¹) * detect (Additive.ofMul two⁻¹) +
      detect (Additive.ofMul two) * detect (Additive.ofMul (-1)) +
      detect (Additive.ofMul two⁻¹) * detect (Additive.ofMul two⁻¹) +
      detect (Additive.ofMul two) * detect (Additive.ofMul (-1)) +
      detect (Additive.ofMul two) * detect (Additive.ofMul (-1)) = 0 := h2
  rw [hi, detect_two, detect_neg_one] at h3
  revert h3
  decide

end

end QOU.Archimedean.PuncturedTorusBundleSharp
