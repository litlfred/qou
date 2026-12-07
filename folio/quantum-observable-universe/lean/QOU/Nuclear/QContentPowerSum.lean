import QOU.Nuclear.UqSU4CasimirOfYoungShape
import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

/-!
# `QOU.Nuclear.QContentPowerSum` — the q-content sum as a power sum of shifted rows

Preregistration: `computations/probes/g5_sector_cut_law/PREREGISTRATION.md`, test P5 (exact, 53 shapes).
Audit: `docs/audits/2026-12-07-g5-sector-cut-law.md` §4.

The classical bridge `UqSU4CasimirContentIdentity` writes the `gl_N` Casimir `⟨λ, λ + 2ρ⟩` as
`N|λ| + 2 · content(λ)`.  This file proves the q-analogue for the Jucys–Murphy eigenvalue
`jmContent q q⁻¹ λ = Σ_b [c(b)]_q` of `UqSU4CasimirOfYoungShape`: with `ℓᵢ = λᵢ − i`,

`(q − 1)(q − q⁻¹) · Σ_b [c(b)]_q = Σᵢ (q^{ℓᵢ} + q^{1−ℓᵢ}) − Σᵢ (q^{−i} + q^{1+i})`
(`jmContent_powerSum`).

The right side is a symmetric function of the shifted rows `ℓᵢ`, the form a central character takes on
the Harish-Chandra side.  The file also records that the class `UqSU4CasimirOfYoungShape`, as stated,
has the instance `casimir = 2 · jmContent` at every `q` (`uqSU4_instance_twice_jm`): the class leaves
`casimir` free, so it carries no hypothesis about U_q(su4).  What is still cited, not proved, is that a
U_q(gl₄) central element has the eigenvalue on the right side (Harish-Chandra isomorphism for U_q;
see the audit for sources).

Field `K`, `q ≠ 0`, integer powers.  No order, no measured value.
-/

namespace QOU.Nuclear.QContentPowerSum

open QOU.Nuclear

variable {K : Type*} [Field K] {q : K}

/-- `(q − q⁻¹) [n]_q = qⁿ − q⁻ⁿ`. -/
theorem qNat_mul (hq : q ≠ 0) (n : ℕ) :
    (q - q⁻¹) * qNat q q⁻¹ n = q ^ (n : ℤ) - q ^ (-(n : ℤ)) := by
  induction n with
  | zero => simp [qNat]
  | succ n ih =>
      simp only [qNat]
      have e1 : q ^ ((n + 1 : ℕ) : ℤ) = q ^ (n : ℤ) * q := by
        rw [Nat.cast_succ, zpow_add_one₀ hq]
      have e2 : q ^ (-((n + 1 : ℕ) : ℤ)) = q ^ (-(n : ℤ)) * q⁻¹ := by
        rw [Nat.cast_succ, neg_add, zpow_add₀ hq, zpow_neg_one]
      have e3 : (q : K) ^ n = q ^ (n : ℤ) := (zpow_natCast q n).symm
      rw [e1, e2, e3]
      linear_combination q⁻¹ * ih

/-- `(q − q⁻¹) [z]_q = q^z − q^{−z}` for every integer `z`. -/
theorem qInt_mul (hq : q ≠ 0) (z : ℤ) :
    (q - q⁻¹) * qInt q q⁻¹ z = q ^ z - q ^ (-z) := by
  cases z with
  | ofNat n => simpa [qInt] using qNat_mul hq n
  | negSucc n =>
      simp only [qInt, mul_neg, qNat_mul hq (n + 1), Int.negSucc_eq, neg_neg]
      push_cast; ring

/-- Box sum of one row: row `i` (from `0`) of length `l`, `Σ_{j<l} [j − i]_q`. -/
def rowJM (q : K) (i : ℕ) : ℕ → K
  | 0 => 0
  | l + 1 => rowJM q i l + qInt q q⁻¹ ((l : ℤ) - (i : ℤ))

theorem rowJM_eq_list (i l : ℕ) :
    rowJM q i l = ((List.range l).map fun j => qInt q q⁻¹ ((j : ℤ) - (i : ℤ))).sum := by
  induction l with
  | zero => rfl
  | succ l ih =>
      rw [rowJM, ih]
      simp [List.range_succ]

/-- The shifted-row term `q^{ℓ} + q^{1−ℓ}` with `ℓ = l − i`, minus its value at `l = 0`. -/
def rowPow (q : K) (i l : ℕ) : K :=
  (q ^ ((l : ℤ) - i) + q ^ (1 - ((l : ℤ) - i))) - (q ^ (-(i : ℤ)) + q ^ (1 + (i : ℤ)))

/-- **Row identity.** -/
theorem row_identity (hq : q ≠ 0) (i l : ℕ) :
    (q - 1) * (q - q⁻¹) * rowJM q i l = rowPow q i l := by
  induction l with
  | zero => simp [rowJM, rowPow]
  | succ l ih =>
      have hm := qInt_mul hq ((l : ℤ) - (i : ℤ))
      have h1 : q ^ (((l + 1 : ℕ) : ℤ) - i) = q * q ^ ((l : ℤ) - i) := by
        rw [show (((l + 1 : ℕ) : ℤ) - i) = ((l : ℤ) - i) + 1 by push_cast; ring,
          zpow_add_one₀ hq, mul_comm]
      have h2 : q ^ (1 - (((l + 1 : ℕ) : ℤ) - i)) = q ^ (-((l : ℤ) - i)) := by
        congr 1; push_cast; ring
      have h3 : q ^ (1 - ((l : ℤ) - i)) = q * q ^ (-((l : ℤ) - i)) := by
        rw [show (1 - ((l : ℤ) - i)) = 1 + -((l : ℤ) - i) by ring, zpow_add₀ hq, zpow_one]
      rw [rowJM, mul_add, ih]
      simp only [rowPow, h1, h2, h3] at hm ⊢
      linear_combination (q - 1) * hm

/-- A sum over `flatMap` is the sum of the block sums. -/
theorem sum_flatMap' (L : List ℕ) (g : ℕ → List K) :
    (L.flatMap g).sum = (L.map fun i => (g i).sum).sum := by
  induction L with
  | nil => simp
  | cons a t ih => rw [List.flatMap_cons, List.sum_append, ih, List.map_cons, List.sum_cons]

/-- `jmContent` as a sum over rows. -/
theorem jmContent_eq_rows (lam : List ℕ) :
    jmContent q q⁻¹ lam = ((List.range lam.length).map fun i => rowJM q i (lam.getD i 0)).sum := by
  unfold jmContent
  rw [sum_flatMap']
  simp only [rowJM_eq_list]

/-- **The q-content identity.**  `(q − 1)(q − q⁻¹) Σ_b [c(b)]_q` is the power sum of the shifted
rows, `Σᵢ (q^{ℓᵢ} + q^{1−ℓᵢ}) − Σᵢ (q^{−i} + q^{1+i})`. -/
theorem jmContent_powerSum (hq : q ≠ 0) (lam : List ℕ) :
    (q - 1) * (q - q⁻¹) * jmContent q q⁻¹ lam
      = ((List.range lam.length).map fun i => rowPow q i (lam.getD i 0)).sum := by
  rw [jmContent_eq_rows]
  generalize List.range lam.length = L
  induction L with
  | nil => simp
  | cons a t ih => rw [List.map_cons, List.sum_cons, mul_add, ih, row_identity hq,
      List.map_cons, List.sum_cons]

/-- A row of length `0` adds nothing, so the power sum can be read over any `N ≥ λ.length` rows. -/
theorem rowPow_zero (i : ℕ) : rowPow q i 0 = 0 := by
  simp [rowPow]

/-- **The class is vacuous as stated.**  `casimir = 2 · jmContent` satisfies it at every `q`. -/
theorem uqSU4_instance_twice_jm {R : Type*} [CommRing R] (q qi : R) (h : q * qi = 1) :
    UqSU4CasimirOfYoungShape q qi (fun lam => 2 * jmContent q qi lam) :=
  ⟨h, fun _ _ _ _ _ => by ring⟩

/-- **The power-sum Casimir satisfies the class.**  Away from `q = ±1`, the casimir
`2 · Σᵢ rowPow / ((q − 1)(q − q⁻¹))` has differences twice the Jucys–Murphy differences. -/
theorem uqSU4_instance_powerSum (hq : q ≠ 0) (h1 : q - 1 ≠ 0) (h2 : q - q⁻¹ ≠ 0) :
    UqSU4CasimirOfYoungShape q q⁻¹ (fun lam =>
      2 * ((List.range lam.length).map fun i => rowPow q i (lam.getD i 0)).sum
        / ((q - 1) * (q - q⁻¹))) := by
  refine ⟨mul_inv_cancel₀ hq, fun lam mu _ _ _ => ?_⟩
  rw [← jmContent_powerSum hq, ← jmContent_powerSum hq]
  have hd : (q - 1) * (q - q⁻¹) ≠ 0 := mul_ne_zero h1 h2
  have key : ∀ x : K, 2 * ((q - 1) * (q - q⁻¹) * x) / ((q - 1) * (q - q⁻¹)) = 2 * x := by
    intro x
    rw [mul_comm ((q - 1) * (q - q⁻¹)) x, ← mul_assoc, mul_div_assoc, div_self hd, mul_one]
  rw [key, key]
  ring

end QOU.Nuclear.QContentPowerSum
