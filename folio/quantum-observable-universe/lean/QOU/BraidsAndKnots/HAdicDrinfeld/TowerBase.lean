import QOU.BraidsAndKnots.HAdicDrinfeld.ModuleTwist
import QOU.BraidsAndKnots.HAdicDrinfeld.ExpLogTrunc
import QOU.BraidsAndKnots.RationalAssociator.KZLevelSix
import QOU.BraidsAndKnots.RationalAssociator.FurushoReduction
import QOU.StandardModel.PhotonBase

/-!
# The h-adic Drinfeld category over the tower base `q = 1 + t`

Ledger lead 9. The photon base `towerBase B = B⟦t⟧` with `q = 1 + t` and its levels
`Level B n = B⟦t⟧ ⧸ (t^(n+1))` (`StandardModel/PhotonBase.lean`) are the formal base of the
corpus. The h-adic Drinfeld category (`Rep.braided`, `Rep.balanced`) needs a commutative
`ℚ`-algebra `k` and a nilpotent scale `c`, and braids by `E(c t)`, `E(x) = exp(x/2)`. This file
puts it over the tower base, with the scale fixed by `q`:

* `hbar n`: `ħ = log q = log(1 + t)`, cut at degree `n + 1`, an element of `Level B n`;
  `scale n = 2ħ`, so that `exp(c/2) = q`.
* `scale_pow`: `c^(n+1) = 0`.
* `expHalf_scale`: **`E_M(c) = 1 + t = q`** for every `M ≥ n + 1`, exactly
  (`ExpLog.expTrunc_logTrunc`). So the braiding eigenvalue `E(c)` of the h-adic category is
  the tower-base `q`, at every level (`expHalf_scale_eq_q`).
* `braidData`: for **`n ≤ 5`, unconditionally**, the braid data with the explicit rational
  associator `phi5Poly` (`assocU4_six`, cut to degree `n + 1`), for every Casimir datum over
  `Level B n`. `braidDataOf` takes any associator modulo degree `n + 1` (the general level;
  `qou-rat8`'s degree-8 certificate would extend the unconditional range to `n ≤ 7`).
* `braided`, `balanced`: the braided monoidal category, and the balanced one with the Casimir
  twist `θ = E(c C)`, over `Level B n`.

`B` is any commutative `ℚ`-algebra. Exact; no analysis, no numerical value.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.TowerBase

open QOU.Photon QOU.BraidsAndKnots.RationalAssociator Finset

section Scale

set_option linter.unusedSectionVars false

variable (B : Type*) [CommRing B] [Algebra ℚ B] (n : ℕ)

/-- The tower variable `t` at level `n`. -/
noncomputable def tL : Level B n := Ideal.Quotient.mk _ PowerSeries.X

theorem tL_pow : tL B n ^ (n + 1) = 0 := by
  rw [tL, ← map_pow, Ideal.Quotient.eq_zero_iff_mem]
  exact Ideal.subset_span rfl

/-- `ħ = log q = log (1 + t)` at level `n`. -/
noncomputable def hbar : Level B n := ExpLog.logTrunc (n + 1) (tL B n)

/-- The scale `c = 2ħ` of the h-adic category, so that `exp(c/2) = q`. -/
noncomputable def scale : Level B n := 2 * hbar B n

theorem hbar_pow : hbar B n ^ (n + 1) = 0 := ExpLog.logTrunc_pow (tL_pow B n)

theorem scale_pow : scale B n ^ (n + 1) = 0 := by
  rw [scale, mul_pow, hbar_pow, mul_zero]

/-- Terms of degree `≥ N` of `E` vanish on an `x` with `x ^ N = 0`. -/
theorem expHalf_of_le {R : Type*} [Ring R] [Algebra ℚ R] {N M : ℕ} (hNM : N ≤ M) {x : R}
    (hx : x ^ N = 0) : expHalf M x = expHalf N x := by
  rw [expHalf_eq_sum, expHalf_eq_sum, ← sum_range_add_sum_Ico _ hNM]
  rw [sum_eq_zero (s := Ico N M), add_zero]
  intro i hi
  obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le (mem_Ico.mp hi).1
  rw [hd, pow_add, hx, zero_mul, smul_zero]

/-- `E_N(2y) = exp_N(y)`. -/
theorem expHalf_two_mul {K : Type*} [CommRing K] [Algebra ℚ K] (N : ℕ) (y : K) :
    expHalf N (2 * y) = expTrunc N y := by
  rw [expHalf_eq_sum, expTrunc_eq_sum_smul]
  refine sum_congr rfl fun i _ => ?_
  rw [Ring.inverse_eq_inv', mul_pow, show (2 : K) ^ i = algebraMap ℚ K (2 ^ i) by rw [map_pow, map_ofNat],
    ← Algebra.smul_def, smul_smul, ehc]
  congr 1
  have h2 : (2 : ℚ) ^ i ≠ 0 := by positivity
  push_cast
  rw [mul_inv, mul_comm ((2 : ℚ) ^ i)⁻¹, mul_assoc, inv_mul_cancel₀ h2, mul_one]

/-- **`E_M(c) = 1 + t`, exactly**, for `M ≥ n + 1`. -/
theorem expHalf_scale {M : ℕ} (hM : n + 1 ≤ M) : expHalf M (scale B n) = 1 + tL B n := by
  rw [expHalf_of_le hM (scale_pow B n), scale, expHalf_two_mul, hbar,
    ExpLog.expTrunc_logTrunc (tL_pow B n)]

/-- **The braiding scale is the tower-base `q`.** -/
theorem expHalf_scale_eq_q {M : ℕ} (hM : n + 1 ≤ M) :
    expHalf M (scale B n) = Ideal.Quotient.mk _ ((towerBase B).q : PowerSeries B) := by
  rw [expHalf_scale B n hM, towerBase_q_level]; rfl

end Scale

/-! ### The categories over a level -/

set_option linter.unusedSectionVars false

universe u w

variable {B : Type u} [CommRing B] [Algebra ℚ B] {n : ℕ} {A : Type w} [Ring A]
  [Algebra (Level B n) A] [Algebra ℚ A] [IsScalarTower ℚ (Level B n) A]

/-- Braid data over `Level B n` from any associator modulo degree `n + 1`. -/
noncomputable def braidDataOf {D : CasimirData (Level B n) A} (U : CounitData D) {Φ : FreeAlgebra ℚ (Fin 2)}
    (hΦ : AssocU4 (n + 1) (expHalfTrunc (n + 1)) Φ) : Rep.BraidData D where
  N := n + 1
  c := scale B n
  hc := scale_pow B n
  U := U
  E := expHalfTrunc (n + 1)
  hE := algebraMapInv_expHalfTrunc (by omega)
  Φ := Φ
  assoc := hΦ

/-- **Unconditional braid data for `n ≤ 5`**, with the explicit rational associator
`phi5Poly` (`assocU4_six`). -/
noncomputable def braidData {D : CasimirData (Level B n) A} (U : CounitData D) (hn : n ≤ 5) :
    Rep.BraidData D where
  N := n + 1
  c := scale B n
  hc := scale_pow B n
  U := U
  E := expHalfTrunc 6
  hE := algebraMapInv_expHalfTrunc (by omega)
  Φ := phi5Poly
  assoc := assocU4_six.trunc (by omega)

/-- **The braided h-adic Drinfeld category over the tower base at level `n ≤ 5`.** -/
noncomputable def braided (D : CasimirData (Level B n) A) (U : CounitData D) (hn : n ≤ 5) :
    letI := Rep.monoidal (braidData U hn).toAssocData
    CategoryTheory.BraidedCategory (Rep.{u, w, u} D) :=
  Rep.braided (braidData U hn)

/-- **The balanced h-adic Drinfeld category over the tower base at level `n ≤ 5`**, with the
Casimir twist `θ = E(c C)`, `c = 2 log q`. -/
noncomputable def balanced (D : CasimirData (Level B n) A) (U : CounitData D) (hn : n ≤ 5)
    (T : TwistData D U) :
    letI := Rep.monoidal (braidData U hn).toAssocData
    letI := Rep.braided (braidData U hn)
    MathlibExt.BalancedCategory (Rep.{u, w, u} D) :=
  Rep.balanced (braidData U hn) 6 rfl (by show n + 1 ≤ 6; omega) (by omega) T

/-- The balanced category at any level, from an associator modulo degree `n + 1`. -/
noncomputable def balancedOf (D : CasimirData (Level B n) A) (U : CounitData D)
    {Φ : FreeAlgebra ℚ (Fin 2)} (hΦ : AssocU4 (n + 1) (expHalfTrunc (n + 1)) Φ)
    (T : TwistData D U) :
    letI := Rep.monoidal (braidDataOf U hΦ).toAssocData
    letI := Rep.braided (braidDataOf U hΦ)
    MathlibExt.BalancedCategory (Rep.{u, w, u} D) :=
  Rep.balanced (braidDataOf U hΦ) (n + 1) rfl le_rfl (by omega) T

/-- In the level-`n` category (`n ≤ 5`) the braiding is `σ ∘ ρ(E(c t))` with `E(c) = q`. -/
theorem braidData_E_scale (D : CasimirData (Level B n) A) (U : CounitData D) (hn : n ≤ 5) :
    expHalf 6 (braidData U hn).c =
      (Ideal.Quotient.mk _ ((towerBase B).q : PowerSeries B) : Level B n) :=
  expHalf_scale_eq_q B n (by omega)

end QOU.BraidsAndKnots.HAdicDrinfeld.TowerBase
