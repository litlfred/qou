/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import QOU.Core.QPochhammerThetaTerm

/-!
# MathlibExt.QPochhammerTheta — `q`-Pochhammer Symbols and Jacobi Theta Series

Combines:
1. **Generic `[CommRing R]` and `[Field K]` algebraic identities (`0` topology):**
   * `qPochFinRing` & `qPochFinRing_succ_left`: finite `q`-Pochhammer `(x; q)_N = ∏_{n < N} (1 - x q^n)`
     over any commutative ring `R`, satisfying `(x; q)_{N+1} = (1 - x) (x q; q)_N`.
   * `jacobiThetaTermField`, `jacobiThetaTermField_div_q`, `jacobiThetaTermField_negSubOne`:
     Laurent theta summand `(-1)^k q^{k(k+1)/2} t^k` over any field `K`, satisfying the termwise
     functional shift `term(q⁻¹ t, q, k + 1) = -t · term(t, q, k)` and root cancellation
     `term(1, q, -k - 1) = -term(1, q, k)`.
2. **Normed-field multipliability & geometric-comparison summability (`|q| < 1`):**
   * `qPochInf`, `qPochInf_multipliable`, `qPochInf_eq_mul_shift`: `(x; q)_∞ = ∏'_{n ≥ 0} (1 - x q^n)`.
   * `jacobiTheta`, `jacobiThetaTerm_summable` (proved directly by quadratic-exponent dominance
     against `summable_geometric_of_lt_one`, with zero `Filter.Tendsto` ratio-test limits),
     `jacobiTheta_div_q`, `jacobiTheta_mul_q`, `jacobiTheta_one`, and `JacobiTripleProduct`.

Archimedean step: T2 jacobiThetaTerm_summable

TODO upstream: `Mathlib.NumberTheory.ModularForms.JacobiTheta` — Laurent Jacobi theta functional shift.

-- Ref: [garoufalidis-wheeler-modular] §2.1, eqs. (46)–(47).
-/

set_option autoImplicit false

namespace MathlibExt.QPochhammerTheta

open Finset

/-! ## §1. Finite `q`-Pochhammer and theta-summand algebra

Algebraic (any commutative ring; Laurent monomials in any commutative division monoid with
negation): lives in `QOU.Core.QPochhammerThetaTerm`, re-exported
here under the old names. -/

export QOU.Core.QPochhammerThetaTerm (qPochFinRing qPochFinRing_succ_left tri two_mul_tri
  tri_sub_one tri_neg_sub_one tri_natCast negSubOne jacobiThetaTermField
  jacobiThetaTermField_div_q jacobiThetaTermField_negSubOne neg_one_zpow_neg_sub_one
  neg_one_zpow_neg_sub_one_group)

/-! ## §2. Infinite `q`-Pochhammer Product & Jacobi Theta Series (`‖q‖ < 1`) -/

/-- `(x; q)_∞ = Π_{n ≥ 0} (1 − x qⁿ)`. -/
noncomputable def qPochInf (x q : ℂ) : ℂ := ∏' n : ℕ, (1 - x * q ^ n)

/-- Multipliability of `(x; q)_∞` for `‖q‖ < 1`. -/
theorem qPochInf_multipliable (x : ℂ) {q : ℂ} (hq : ‖q‖ < 1) :
    Multipliable fun n : ℕ => (1 - x * q ^ n) := by
  have hs : Summable fun n : ℕ => ‖-(x * q ^ n)‖ := by
    simp only [norm_neg, norm_mul, norm_pow]
    exact (summable_geometric_of_lt_one (norm_nonneg q) hq).mul_left _
  simpa [sub_eq_add_neg] using multipliable_one_add_of_summable hs

/-- `(x; q)_∞ = (1 − x) (xq; q)_∞`. -/
theorem qPochInf_eq_mul_shift (x : ℂ) {q : ℂ} (hq : ‖q‖ < 1) :
    qPochInf x q = (1 - x) * qPochInf (x * q) q := by
  have hf : (fun n : ℕ => 1 - x * q ^ (n + 1)) = fun n : ℕ => 1 - x * q * q ^ n :=
    funext fun n => by ring
  have hm : Multipliable (fun n : ℕ => 1 - x * q ^ (n + 1)) := by
    rw [hf]; exact qPochInf_multipliable (x * q) hq
  have h := tprod_eq_zero_mul' (f := fun n : ℕ => 1 - x * q ^ n) hm
  rw [qPochInf, qPochInf, h, hf]
  simp

/-- The `k`-th term `(−1)^k q^{k(k+1)/2} t^k` over `ℂ`. -/
noncomputable def jacobiThetaTerm (t q : ℂ) (k : ℤ) : ℂ := (-1) ^ k * q ^ tri k * t ^ k

/-- `θ(t; q) = Σ_{k ∈ ℤ} (−1)^k q^{k(k+1)/2} t^k` (Garoufalidis–Wheeler (46), series side). -/
noncomputable def jacobiTheta (t q : ℂ) : ℂ := ∑' k : ℤ, jacobiThetaTerm t q k

/-- Norm of `jacobiThetaTerm`. -/
theorem norm_jacobiThetaTerm (t q : ℂ) (k : ℤ) :
    ‖jacobiThetaTerm t q k‖ = ‖q‖ ^ tri k * ‖t‖ ^ k := by
  simp [jacobiThetaTerm, norm_zpow]

/-- Summability of the Jacobi theta series for `t ≠ 0`, `0 < ‖q‖ < 1`, proved directly by
quadratic-exponent dominance against `summable_geometric_of_lt_one`. -/
theorem jacobiThetaTerm_summable {t q : ℂ} (ht : t ≠ 0) (hq0 : q ≠ 0) (hq : ‖q‖ < 1) :
    Summable (jacobiThetaTerm t q) := by
  have hqn : 0 < ‖q‖ := norm_pos_iff.mpr hq0
  have htn : 0 < ‖t‖ := norm_pos_iff.mpr ht
  have hgeom : Summable (fun m : ℕ => ‖q‖ ^ m) :=
    summable_geometric_of_lt_one hqn.le hq
  rw [← summable_norm_iff, summable_int_iff_summable_nat_and_neg]
  constructor
  · obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (inv_pos.mpr htn) hq
    have hrs : ‖q‖ ^ N * ‖t‖ ≤ 1 := by
      have hmul := mul_le_mul_of_nonneg_right hN.le htn.le
      rwa [inv_mul_cancel₀ htn.ne'] at hmul
    set K := 2 * N + 2
    refine (summable_nat_add_iff K).mp ?_
    refine Summable.of_nonneg_of_le (fun m => norm_nonneg _) (fun m => ?_) hgeom
    set n := m + K
    rw [norm_jacobiThetaTerm, tri_natCast, zpow_natCast, zpow_natCast]
    have hexp : N * n + m ≤ n * (n + 1) / 2 := by
      have h2 : 2 * (N * n + m) ≤ n * (n + 1) := by dsimp [n, K]; nlinarith
      omega
    have hqpow : ‖q‖ ^ (n * (n + 1) / 2) ≤ ‖q‖ ^ (N * n + m) :=
      pow_le_pow_of_le_one hqn.le hq.le hexp
    calc ‖q‖ ^ (n * (n + 1) / 2) * ‖t‖ ^ n
        ≤ ‖q‖ ^ (N * n + m) * ‖t‖ ^ n :=
          mul_le_mul_of_nonneg_right hqpow (pow_nonneg htn.le n)
      _ = ‖q‖ ^ m * (‖q‖ ^ N * ‖t‖) ^ n := by rw [pow_add, pow_mul, mul_pow]; ring
      _ ≤ ‖q‖ ^ m * 1 :=
          mul_le_mul_of_nonneg_left (pow_le_one₀ (by positivity) hrs) (pow_nonneg hqn.le m)
      _ = ‖q‖ ^ m := mul_one _
  · obtain ⟨M, hM⟩ := exists_pow_lt_of_lt_one htn hq
    have hrs : ‖q‖ ^ M * ‖t‖⁻¹ ≤ 1 := by
      have hmul := mul_le_mul_of_nonneg_right hM.le (inv_nonneg.mpr htn.le)
      rwa [mul_inv_cancel₀ htn.ne'] at hmul
    set K := 2 * M + 3
    refine (summable_nat_add_iff K).mp ?_
    refine Summable.of_nonneg_of_le (fun m => norm_nonneg _) (fun m => ?_) hgeom
    set d := m + 2 * M + 2
    have hmK : m + K = d + 1 := by dsimp [d, K]; omega
    rw [hmK, norm_jacobiThetaTerm]
    have hneg_tri : tri (-((d + 1 : ℕ) : ℤ)) = ((d * (d + 1) / 2 : ℕ) : ℤ) := by
      rw [show -((d + 1 : ℕ) : ℤ) = -(d : ℤ) - 1 by push_cast; ring, tri_neg_sub_one, tri_natCast]
    have hneg_t : ‖t‖ ^ (-((d + 1 : ℕ) : ℤ)) = (‖t‖⁻¹) ^ (d + 1) := by
      rw [zpow_neg, zpow_natCast, inv_pow]
    rw [hneg_tri, zpow_natCast, hneg_t]
    have hexp : M * (d + 1) + m ≤ d * (d + 1) / 2 := by
      have h2 : 2 * (M * (d + 1) + m) ≤ d * (d + 1) := by dsimp [d]; nlinarith
      omega
    have hqpow : ‖q‖ ^ (d * (d + 1) / 2) ≤ ‖q‖ ^ (M * (d + 1) + m) :=
      pow_le_pow_of_le_one hqn.le hq.le hexp
    calc ‖q‖ ^ (d * (d + 1) / 2) * (‖t‖⁻¹) ^ (d + 1)
        ≤ ‖q‖ ^ (M * (d + 1) + m) * (‖t‖⁻¹) ^ (d + 1) :=
          mul_le_mul_of_nonneg_right hqpow (pow_nonneg (inv_nonneg.mpr htn.le) _)
      _ = ‖q‖ ^ m * (‖q‖ ^ M * ‖t‖⁻¹) ^ (d + 1) := by rw [pow_add, pow_mul, mul_pow]; ring
      _ ≤ ‖q‖ ^ m * 1 :=
          mul_le_mul_of_nonneg_left (pow_le_one₀ (by positivity) hrs) (pow_nonneg hqn.le m)
      _ = ‖q‖ ^ m := mul_one _

/-- **Functional equation** (Garoufalidis–Wheeler (47)): `θ(q⁻¹ t; q) = −t θ(t; q)`. -/
theorem jacobiTheta_div_q {t q : ℂ} (ht : t ≠ 0) (hq0 : q ≠ 0) (_hq : ‖q‖ < 1) :
    jacobiTheta (q⁻¹ * t) q = -t * jacobiTheta t q := by
  rw [jacobiTheta, jacobiTheta, ← (Equiv.addRight (1 : ℤ)).tsum_eq, ← tsum_mul_left]
  congr 1; funext k
  have h := congrArg Units.val (jacobiThetaTermField_div_q (Units.mk0 t ht) (Units.mk0 q hq0) k)
  simpa [Equiv.coe_addRight, jacobiThetaTerm, jacobiThetaTermField,
    Units.val_zpow_eq_zpow_val] using h

/-- Forward form of (47): `θ(qt; q) = −θ(t; q)/(qt)`. -/
theorem jacobiTheta_mul_q {t q : ℂ} (ht : t ≠ 0) (hq0 : q ≠ 0) (hq : ‖q‖ < 1) :
    jacobiTheta (q * t) q = -jacobiTheta t q / (q * t) := by
  have h := jacobiTheta_div_q (mul_ne_zero hq0 ht) hq0 hq
  rw [← mul_assoc, inv_mul_cancel₀ hq0, one_mul] at h
  rw [eq_div_iff (mul_ne_zero hq0 ht), h]; ring

/-- **Reflection**: `θ(t⁻¹; q) = −t θ(t; q)`, from `k ↦ −k − 1`. -/
theorem jacobiTheta_inv {t : ℂ} (ht : t ≠ 0) (q : ℂ) :
    jacobiTheta t⁻¹ q = -t * jacobiTheta t q := by
  rw [jacobiTheta, jacobiTheta, ← negSubOne.tsum_eq, ← tsum_mul_left]
  exact tsum_congr fun k => jacobiThetaTermField_negSubOne ht.isUnit q k

/-- `θ(1; q) = 0`: the reflection at `t = 1`. -/
theorem jacobiTheta_one (q : ℂ) : jacobiTheta 1 q = 0 := by
  have h := jacobiTheta_inv one_ne_zero q
  rw [inv_one] at h
  linear_combination h / 2

/-- **The Jacobi triple product** (product side of Garoufalidis–Wheeler (46)), as a
statement, proved in `MathlibExt.JacobiTripleProductAnalytic.jacobiTripleProduct`: `θ(t; q) = (qt; q)_∞ (t⁻¹; q)_∞ (q; q)_∞` for `t ≠ 0`, `0 < ‖q‖ < 1`. -/
def JacobiTripleProduct : Prop :=
  ∀ t q : ℂ, t ≠ 0 → q ≠ 0 → ‖q‖ < 1 →
    jacobiTheta t q = qPochInf (q * t) q * qPochInf t⁻¹ q * qPochInf q q

end MathlibExt.QPochhammerTheta
