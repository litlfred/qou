import QOU.Nuclear.UqSU4CasimirOfYoungShape
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.LinearCombination

/-!
# `QOU.Nuclear.QContentPowerSum` — the q-content sum as a power sum of shifted rows

Preregistration: `computations/probes/g5_sector_cut_law/PREREGISTRATION.md`, test P5 (exact, 53 shapes).
Audit: `docs/audits/2026-12-07-g5-sector-cut-law.md` §4.

The classical bridge `UqSU4CasimirContentIdentity` writes the `gl_N` Casimir `⟨λ, λ + 2ρ⟩` as
`N|λ| + 2 · content(λ)`.  This file proves the q-analogue for the Jucys–Murphy eigenvalue
`jmContent q qi λ = Σ_b [c(b)]_q` of `UqSU4CasimirOfYoungShape`: with `ℓᵢ = λᵢ − i`,

`(q − 1)(q − q⁻¹) · Σ_b [c(b)]_q = Σᵢ (q^{ℓᵢ} + q^{1−ℓᵢ}) − Σᵢ (q^{−i} + q^{1+i})`
(`jmContent_powerSum`), written without negative powers: `q^{ℓᵢ} = qˡ qiⁱ`, `q^{1−ℓᵢ} = q^{i+1} qiˡ`.

The right side is a symmetric function of the shifted rows `ℓᵢ`, the form a central character takes on
the Harish-Chandra side.  The file also records that the class `UqSU4CasimirOfYoungShape`, as stated,
has the instance `casimir = 2 · jmContent` at every `q` (`uqSU4_instance_twice_jm`): the class leaves
`casimir` free, so it carries no hypothesis about U_q(su4).  What is still cited, not proved, is that a
U_q(gl₄) central element has the eigenvalue on the right side (Harish-Chandra isomorphism for U_q;
see the audit for sources).

Base ring (section 7c): commutative ring, `q` and `qi` as data with `q * qi = 1`.  No division, no
order, no measured value.
-/

namespace QOU.Nuclear.QContentPowerSum

open QOU.Nuclear

variable {R : Type*} [CommRing R] {q qi : R}

/-- `(q − qi) [n]_q = qⁿ − qiⁿ`. -/
theorem qNat_mul (h : q * qi = 1) (n : ℕ) : (q - qi) * qNat q qi n = q ^ n - qi ^ n := by
  induction n with
  | zero => simp [qNat]
  | succ n ih =>
      simp only [qNat, pow_succ]
      linear_combination qi * ih

/-- `(q − qi) [j − i]_q = qʲ qiⁱ − qⁱ qiʲ` for natural `i, j`. -/
theorem qInt_sub_mul (h : q * qi = 1) (j i : ℕ) :
    (q - qi) * qInt q qi ((j : ℤ) - (i : ℤ)) = q ^ j * qi ^ i - q ^ i * qi ^ j := by
  have hp : ∀ m : ℕ, (q * qi) ^ m = 1 := fun m => by rw [h, one_pow]
  rcases le_or_gt i j with hij | hij
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hij
    have e : ((i + d : ℕ) : ℤ) - (i : ℤ) = (d : ℤ) := by push_cast; ring
    rw [e]
    show (q - qi) * qNat q qi d = _
    rw [qNat_mul h d]
    linear_combination (qi ^ d - q ^ d) * hp i
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hij
    have e : (j : ℤ) - ((j + d + 1 : ℕ) : ℤ) = Int.negSucc d := by
      rw [Int.negSucc_eq]; push_cast; ring
    rw [e]
    simp only [qInt, mul_neg]
    rw [qNat_mul h (d + 1)]
    linear_combination (q ^ (d + 1) - qi ^ (d + 1)) * hp j

/-- Box sum of one row: row `i` (from `0`) of length `l`, `Σ_{j<l} [j − i]_q`. -/
def rowJM (q qi : R) (i : ℕ) : ℕ → R
  | 0 => 0
  | l + 1 => rowJM q qi i l + qInt q qi ((l : ℤ) - (i : ℤ))

theorem rowJM_eq_list (i l : ℕ) :
    rowJM q qi i l = ((List.range l).map fun j => qInt q qi ((j : ℤ) - (i : ℤ))).sum := by
  induction l with
  | zero => rfl
  | succ l ih =>
      rw [rowJM, ih]
      simp [List.range_succ]

/-- The shifted-row term `q^{ℓ} + q^{1−ℓ}`, `ℓ = l − i`, minus its value at `l = 0`, with no negative
powers: `(qˡ qiⁱ + q^{i+1} qiˡ) − (qiⁱ + q^{i+1})`. -/
def rowPow (q qi : R) (i l : ℕ) : R :=
  (q ^ l * qi ^ i + q ^ (i + 1) * qi ^ l) - (qi ^ i + q ^ (i + 1))

/-- **Row identity.** -/
theorem row_identity (h : q * qi = 1) (i l : ℕ) :
    (q - 1) * (q - qi) * rowJM q qi i l = rowPow q qi i l := by
  induction l with
  | zero => simp [rowJM, rowPow]
  | succ l ih =>
      have hm := qInt_sub_mul h l i
      rw [rowJM, mul_add, ih, mul_assoc, hm]
      simp only [rowPow, pow_succ]
      linear_combination (-(q ^ i * qi ^ l)) * h

/-- A sum over `flatMap` is the sum of the block sums. -/
theorem sum_flatMap' (L : List ℕ) (g : ℕ → List R) :
    (L.flatMap g).sum = (L.map fun i => (g i).sum).sum := by
  induction L with
  | nil => simp
  | cons a t ih => rw [List.flatMap_cons, List.sum_append, ih, List.map_cons, List.sum_cons]

/-- `jmContent` as a sum over rows. -/
theorem jmContent_eq_rows (lam : List ℕ) :
    jmContent q qi lam = ((List.range lam.length).map fun i => rowJM q qi i (lam.getD i 0)).sum := by
  unfold jmContent
  rw [sum_flatMap']
  simp only [rowJM_eq_list]

/-- **The q-content identity.** -/
theorem jmContent_powerSum (h : q * qi = 1) (lam : List ℕ) :
    (q - 1) * (q - qi) * jmContent q qi lam
      = ((List.range lam.length).map fun i => rowPow q qi i (lam.getD i 0)).sum := by
  rw [jmContent_eq_rows]
  generalize List.range lam.length = L
  induction L with
  | nil => simp
  | cons a t ih => rw [List.map_cons, List.sum_cons, mul_add, ih, row_identity h,
      List.map_cons, List.sum_cons]

/-- A row of length `0` adds nothing, so the power sum can be read over any `N ≥ λ.length` rows. -/
theorem rowPow_zero (i : ℕ) : rowPow q qi i 0 = 0 := by
  simp [rowPow]

/-- **Differences.**  `(q − 1)(q − qi)` times a difference of Jucys–Murphy content sums is the
difference of the power sums (the division-free form of "the power-sum Casimir satisfies the class"). -/
theorem jmContent_diff_powerSum (h : q * qi = 1) (lam mu : List ℕ) :
    (q - 1) * (q - qi) * (2 * (jmContent q qi lam - jmContent q qi mu))
      = 2 * (((List.range lam.length).map fun i => rowPow q qi i (lam.getD i 0)).sum
        - ((List.range mu.length).map fun i => rowPow q qi i (mu.getD i 0)).sum) := by
  rw [← jmContent_powerSum h, ← jmContent_powerSum h]; ring

/-- **The class is vacuous as stated.**  `casimir = 2 · jmContent` satisfies it at every `q`. -/
theorem uqSU4_instance_twice_jm (h : q * qi = 1) :
    UqSU4CasimirOfYoungShape q qi (fun lam => 2 * jmContent q qi lam) :=
  ⟨h, fun _ _ _ _ _ => by ring⟩

end QOU.Nuclear.QContentPowerSum
