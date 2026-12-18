import L6.GlueB
import L6.HAssemble
import L6.Inv
import QOU.BraidsAndKnots.RationalAssociator.ExpHalfTrunc
open QOU.BraidsAndKnots.RationalAssociator.U4NF
open QOU.BraidsAndKnots.RationalAssociator
open QOU.BraidsAndKnots.RationalAssociator.Natural

/-!
# `1 + Φ₂ + Φ₄ + Φ₆` is an associator in `U4 7`

The hexagon (`hexagon_seven`) is a three-strand computation (`hex_ev`, only `t₁₂, t₁₃, t₂₃`);
inversion (5.12) is the word identity `inv_mem_FF`; the pentagon is `pentagon_seven_lie`.
-/

namespace L6

local notation "U" => U4 7

theorem KE1 (b2 b4 b6 : U) : (5806080 : ℚ) • (1 + (24 : ℚ)⁻¹ • b2 +
    (5760 : ℚ)⁻¹ • (b4 + (5 : ℚ) • (b2 * b2)) +
    (5806080 : ℚ)⁻¹ • (b6 + (21 : ℚ) • (b2 * b4) + (21 : ℚ) • (b4 * b2) + (70 : ℚ) • (b2 * b2 * b2))) =
    ((5806080 : ℤ) : U) + ((241920 : ℤ) : U) * b2 + ((1008 : ℤ) : U) * (b4 + ((5 : ℤ) : U) * (b2 * b2)) +
      (b6 + ((21 : ℤ) : U) * (b2 * b4) + ((21 : ℤ) : U) * (b4 * b2) + ((70 : ℤ) : U) * (b2 * b2 * b2)) := by
  have h1 : ((5806080 : ℤ) : U) = (5806080 : ℚ) • (1 : U) := by
    rw [Algebra.smul_def, mul_one, map_ofNat]; norm_cast
  rw [h1]
  simp only [ic]
  simp only [Int.cast_ofNat]
  module

theorem KF (x y : U) : (5806080 : ℚ) • eval x y (1 + phiDeg2 + phiDeg4 + phiDeg6) =
    ((5806080 : ℤ) : U) + ((241920 : ℤ) : U) * evL x y B2T +
      ((1008 : ℤ) : U) * (evL x y B4T + ((5 : ℤ) : U) * (evL x y B2T * evL x y B2T)) +
      (evL x y B6T + ((21 : ℤ) : U) * (evL x y B2T * evL x y B4T) +
        ((21 : ℤ) : U) * (evL x y B4T * evL x y B2T) +
        ((70 : ℤ) : U) * (evL x y B2T * evL x y B2T * evL x y B2T)) := by
  simp only [map_add, map_one, phiDeg2_lie, phiDeg4_lie, phiDeg6_lie, map_smul, map_mul, eval_Bf]
  exact KE1 _ _ _

theorem EE (x : U) : (46080 : ℚ) • eval x 0 (expHalfTrunc 7) =
    ((46080 : ℤ) : U) + ((23040 : ℤ) : U) * x + ((5760 : ℤ) : U) * (x * x) +
      ((960 : ℤ) : U) * (x * x * x) + ((120 : ℤ) : U) * (x * x * x * x) +
      ((12 : ℤ) : U) * (x * x * x * x * x) + ((1 : ℤ) : U) * (x * x * x * x * x * x) := by
  have h1 : ((46080 : ℤ) : U) = (46080 : ℚ) • (1 : U) := by
    rw [Algebra.smul_def, mul_one, map_ofNat]; norm_cast
  rw [h1]
  simp only [expHalfTrunc, map_sum, map_smul, map_pow, eval_X, Finset.sum_range_succ,
    Finset.sum_range_zero, zero_add, pow_zero, pow_one, ic, Nat.factorial]
  simp only [pow_succ, pow_zero, one_mul, Int.cast_ofNat, Int.cast_one]
  norm_num
  module

theorem scal_cancel {x y : U} {c : ℚ} (hc : c ≠ 0) (h : c • x = c • y) : x = y := by
  have := congrArg (fun z => c⁻¹ • z) h
  simpa only [smul_smul, inv_mul_cancel₀ hc, one_smul] using this

set_option maxHeartbeats 0 in
/-- **The hexagon in `U4 7`** for `1 + Φ₂ + Φ₄ + Φ₆` with `exp(X/2)` truncated at degree 7. -/
theorem hexagon_seven :
    Hexagon (1 + phiDeg2 + phiDeg4 + phiDeg6) (expHalfTrunc 7) (t 7 0) (t 7 1) (t 7 3) := by
  have hx := hex_ev (A := a hD) (T := Tgen hD) (rules hD) (Tgen_central hD) hz
  simp only [hsubs, sP, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
    Matrix.head_cons, ev_append, ev_P12, ev_P13, ev_P23] at hx
  rw [← KF, ← KF, ← KF, ← EE, ← EE, ← EE, ic] at hx
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul] at hx
  unfold Hexagon
  refine scal_cancel (c := (5806080 : ℚ) ^ 3 * 46080 ^ 2) (by norm_num) ?_
  convert hx using 2 <;> norm_num

/-- **Inversion (5.12) in `U4 7`.** -/
theorem inv_seven : Inv512 (Fil 7 1) (1 + phiDeg2 + phiDeg4 + phiDeg6) := fun a b ha hb => by
  have h := eval_mem_Fil (N := 7) ha hb inv_mem_FF
  rw [map_sub, map_mul, eval_swapA, map_one] at h
  exact sub_eq_zero.mp (eq_zero_of_mem_Fil h)

theorem map_evBT {A B : Type*} [Ring A] [Ring B] [Algebra ℚ A] [Algebra ℚ B] (f : A →ₐ[ℚ] B)
    (x y : A) (u : BT) : f (evBT x y u) = evBT (f x) (f y) u := by
  induction u with
  | X => rfl
  | Y => rfl
  | br u v hu hv => simp [evBT, hu, hv]

theorem evBT_zero {R : Type*} [Ring R] (u : BT) : evBT (0 : R) 0 u = 0 := by
  induction u with
  | X => rfl
  | Y => rfl
  | br u v hu hv => simp [evBT, hu, hv]

theorem algebraMapInv_Bf (l : List (ℤ × BT)) : FreeAlgebra.algebraMapInv (Bf l) = 0 := by
  induction l with
  | nil => simp [Bf, evL]
  | cons p l ih =>
    obtain ⟨c, u⟩ := p
    simp only [Bf, evL] at ih ⊢
    rw [map_add, map_mul, ih, map_evBT]
    have h0 : ∀ i, FreeAlgebra.algebraMapInv (FreeAlgebra.ι ℚ i : FreeAlgebra ℚ (Fin 2)) = 0 :=
      fun i => by simp [FreeAlgebra.algebraMapInv]
    simp [h0, evBT_zero]

/-- **`1 + Φ₂ + Φ₄ + Φ₆` is an associator in `U4 7`.** -/
theorem assocU4_seven : AssocU4 7 (expHalfTrunc 7) (1 + phiDeg2 + phiDeg4 + phiDeg6) where
  const := by
    simp [phiDeg2_lie, phiDeg4_lie, phiDeg6_lie, algebraMapInv_Bf]
  inv := inv_seven
  hex := hexagon_seven
  pent := pentagon_seven_lie

end L6
