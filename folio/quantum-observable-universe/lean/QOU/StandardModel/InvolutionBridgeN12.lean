import Mathlib.Algebra.Ring.Parity
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Finset.Card
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Ring
import Mathlib.Tactic.DeriveFintype
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# `QOU.StandardModel.InvolutionBridgeN12` — testing `InvolutionQuotientSectorBridge`

Named choice `N12`, round 2. The premise `InvolutionQuotientSectorBridge`
(`ElectroweakSectorCanonicalCriteriaN12.lean`) says: a carrier is a bar-odd doublet iff its Seifert
genus is the genus of `Σ₄ / ι` for an involution `ι` of Bring's surface. This file records the exact
data behind three tests (probes in `computations/probes/n12_involution_bridge/`, exact, preregistered):

1. **Milnor fibre (`F_k = {x² + y^{2k} = 1}`).** `H₁(F_k; ℚ) = ⊕_{j=1}^{2k-1} E_j`, `E_j` the
   `ζ^j`-eigenline of the deck `ρ : y ↦ ζ y` (`ζ` a primitive `2k`-th root). The monodromy acts on
   `E_j` by `-ζ^j` (reduced Burau at `t = ζ^j`), the SU(2) centre `m = -1` by `-(-1)^j`
   (`centre_eigen`), so `m` fixes every index `j`; the KL bar `t ↦ t⁻¹` sends `E_j` to `E_{2k-j}`
   (`bar_eigen`), as complex conjugation does. So `m` is **not** the bar involution
   (`bar_ne_centre`). Ranks: `m`-invariant `k`, anti-invariant `k - 1` (`centre_ranks`).
2. **Bring's surface.** Exact fixed-point counts give `tr(g | H₁) = 2 - #Fix(g)` and
   `H₁(B; ℚ) = 2 (sgn ⊗ std)` (`bring_h1_char_eq`, `bring_h1_inner`); a transposition has
   eigenspaces `(+1, -1) = (2, 6)`, a double transposition `(4, 4)` (`bring_involution_eigen`).
   Complex conjugation is free on `B`, with `χ(B / c) = -3` odd: not a closed orientable surface
   (`conj_quotient_not_orientable`); and no involution of genus 4 that preserves orientation is
   free (`no_free_orientation_preserving_involution`).
3. **No forced matching.** Comparing a carrier invariant with an invariant of the two involution
   classes, five natural rules exclude five different slot sets: the bridge's rule (Seifert genus
   vs quotient genus) excludes `H`; Seifert genus vs Prym dimension excludes `W`; invariant rank vs
   invariant rank excludes `Z`; quotient genus vs quotient genus excludes nothing; anti-invariant
   rank vs anti-invariant rank excludes everything (`no_forced_exclusion`). Each slot is the
   unique excluded one for some rule, so the involution data alone do not force `H` to be the
   singlet.

Mathlib only, ring-first, no division, no `sorry`, no new axioms.

-- Ref: [milnor1968] (Milnor fibre, monodromy of weighted homogeneous singularities)
-- Ref: [farkas-kra1992] §V.1–V.2 (Riemann–Hurwitz, Lefschetz fixed-point formula)
-- Ref: [weber2005] (Bring's surface, Aut = S₅)
-/

set_option autoImplicit false

namespace QOU.StandardModel.InvolutionBridgeN12

open Finset

/-! ## 1. Milnor fibre: the SU(2) centre and the bar involution act differently -/

section Milnor

variable {R : Type*} [CommRing R]

/-- The monodromy `h = τρ` acts on `E_j` by `-ζ^j`; the SU(2) centre `m = τ ρ^k` (`τ = -1` on
`H₁`) acts by `-(ζ^j)^k`. With `ζ^k = -1` this is `-(-1)^j`: it depends on `j` only through its
parity, and in particular `m` preserves each `E_j`. -/
theorem centre_eigen (z : R) (k j : ℕ) (hz : z ^ k = -1) : -((z ^ j) ^ k) = -(-1 : R) ^ j := by
  rw [← pow_mul, mul_comm, pow_mul, hz]

/-- The bar involution `t ↦ t⁻¹` at `t = ζ^j` lands on `t = ζ^{n-j}` (`ζ^n = 1`): the inverse of
`ζ^j` is `ζ^{n-j}`. -/
theorem bar_eigen (z : R) (n j : ℕ) (hj : j ≤ n) (hz : z ^ n = 1) : z ^ j * z ^ (n - j) = 1 := by
  rw [← pow_add, Nat.add_sub_cancel' hj, hz]

/-- The centre `m` is `j ↦ j` on eigen-indices; the bar is `j ↦ n - j`. They differ on `E_1`
whenever `n ≥ 3` (all carriers: `n = 2k ≥ 4`). -/
theorem bar_ne_centre (n : ℕ) (hn : 3 ≤ n) : n - 1 ≠ 1 := by omega

/-- `m` and the bar commute: `m` has the same sign on `E_j` and `E_{2k-j}`. -/
theorem centre_sign_bar_invariant (k j : ℕ) (hj : j ≤ 2 * k) :
    (-1 : ℤ) ^ j = (-1 : ℤ) ^ (2 * k - j) := by
  have h : (-1 : ℤ) ^ j * (-1 : ℤ) ^ (2 * k - j) = 1 := by
    rw [← pow_add, Nat.add_sub_cancel' hj, pow_mul]; norm_num
  rcases neg_one_pow_eq_or ℤ j with h1 | h1 <;> rw [h1] at h ⊢ <;> linarith

/-- Number of `j ∈ [1, 2k-1]` with `m`-eigenvalue `+1` (`j` odd) and `-1` (`j` even). -/
def centreInvRank (k : ℕ) : ℕ := ((Icc 1 (2 * k - 1)).filter (fun j => j % 2 = 1)).card
def centreAntiRank (k : ℕ) : ℕ := ((Icc 1 (2 * k - 1)).filter (fun j => j % 2 = 0)).card

/-- **Ranks of the SU(2)-centre eigenspaces on `H₁(F_k)`:** `k` invariant, `k - 1` anti-invariant.
The invariant rank equals `rank H₁(F_k / ±1) = 2g' + b' - 1` for the round-1 quotient data
`(g', b') = (1,1), (1,2), (2,1)` at `k = 2, 3, 4`. -/
theorem centre_ranks : ∀ k ∈ Icc 2 12, centreInvRank k = k ∧ centreAntiRank k = k - 1 := by
  decide

theorem centre_inv_rank_eq_quotient_rank :
    centreInvRank 2 = 2 * 1 + 1 - 1 ∧ centreInvRank 3 = 2 * 1 + 2 - 1 ∧
      centreInvRank 4 = 2 * 2 + 1 - 1 := by decide

end Milnor

/-! ## 2. Bring's surface: the `S₅`-module `H₁(B; ℚ)` -/

/-- Conjugacy classes of `S₅`. -/
inductive S5Class | e | t | d | c3 | c32 | c4 | c5
  deriving DecidableEq, Repr, Fintype

open S5Class

def S5Class.size : S5Class → ℤ
  | e => 1 | t => 10 | d => 15 | c3 => 20 | c32 => 20 | c4 => 30 | c5 => 24

def S5Class.sgn : S5Class → ℤ
  | e => 1 | t => -1 | d => 1 | c3 => 1 | c32 => -1 | c4 => -1 | c5 => 1

/-- Fixed letters among `{1,…,5}`. -/
def S5Class.letters : S5Class → ℤ
  | e => 5 | t => 3 | d => 1 | c3 => 2 | c32 => 0 | c4 => 1 | c5 => 0

/-- Fixed points on Bring's curve, computed exactly (`bring_h1_s5_module.py`, Q1). -/
def bringFix : S5Class → ℤ
  | e => 0 | t => 6 | d => 2 | c3 => 0 | c32 => 0 | c4 => 2 | c5 => 4

/-- Character of `H₁(B; ℚ)`: rank `8` at `e`, Lefschetz `2 - #Fix` elsewhere. -/
def chiH1 (g : S5Class) : ℤ := if g = e then 8 else 2 - bringFix g

/-- Character of `sgn ⊗ std`. -/
def sgnStd (g : S5Class) : ℤ := g.sgn * (g.letters - 1)

theorem bring_h1_char_eq : ∀ g : S5Class, chiH1 g = 2 * sgnStd g := by decide

/-- `120 ⟨χ, χ⟩ = 480` and `120 ⟨χ, sgn ⊗ std⟩ = 240`, i.e. `⟨χ,χ⟩ = 4`, multiplicity `2`
(division-free form). -/
theorem bring_h1_inner :
    (∑ g : S5Class, g.size * chiH1 g * chiH1 g) = 4 * 120 ∧
      (∑ g : S5Class, g.size * chiH1 g * sgnStd g) = 2 * 120 ∧
      (∑ g : S5Class, g.size * sgnStd g * sgnStd g) = 1 * 120 := by decide

/-- **Involution eigenspaces on `H₁(B)`** (rank 8): `2·dim(±1) = 8 ± tr`. Transposition `(2, 6)`,
double transposition `(4, 4)`; invariant rank `= 2 g'` with `g' = 1, 2`. -/
theorem bring_involution_eigen :
    (2 * 2 = 8 + chiH1 t ∧ 2 * 6 = 8 - chiH1 t) ∧ (2 * 4 = 8 + chiH1 d ∧ 2 * 4 = 8 - chiH1 d) := by
  decide

/-- Riemann–Hurwitz check of the `S₅` action (signature `(0; 2, 4, 5)`):
`2·4 − 2 = 120(−2) + 120(1 − 1/2) + 120(1 − 1/4) + 120(1 − 1/5)`, scaled to integers. -/
theorem bring_rh_check : (6 : ℤ) = 120 * (-2) + 60 + 90 + 96 := by norm_num

/-- A fixed-point-free involution of a closed genus-4 surface cannot preserve orientation:
`6 = 2(2g' − 2) + 0` has no integer solution. -/
theorem no_free_orientation_preserving_involution (g' : ℤ) : (6 : ℤ) ≠ 2 * (2 * g' - 2) := by
  omega

/-- Complex conjugation is free on Bring's curve (`Σ xᵢ² = 0` has no nonzero real solution), so
`χ(B / c) = −6 / 2 = −3`, odd: the quotient is no closed orientable surface `2 − 2g'`. -/
theorem conj_quotient_not_orientable (g' : ℤ) : 2 * (-3 : ℤ) = 2 - 2 * 4 ∧ (-3 : ℤ) ≠ 2 - 2 * g' :=
  ⟨by norm_num, by omega⟩

/-! ## 3. No matching rule is forced -/

/-- Electroweak slots `σ^{2k}`, `k = 2, 3, 4`. -/
inductive Slot | W | Z | H
  deriving DecidableEq, Repr, Fintype

def Slot.k : Slot → ℕ
  | .W => 2 | .Z => 3 | .H => 4

/-- Involution classes of `Aut(B) = S₅`: transposition, double transposition. -/
inductive Inv | t | d
  deriving DecidableEq, Repr, Fintype

/-- Quotient genus `g'` of `B / ι` (`1`, `2`). -/
def Inv.qgenus : Inv → ℕ
  | .t => 1 | .d => 2

/-- A matching rule: compare a carrier invariant with an involution invariant. -/
structure Rule where
  carrier : Slot → ℕ
  bring : Inv → ℕ

/-- Slot `s` is *not* matched by any involution class under the rule (a rule "singlet"). -/
def Rule.Excluded (ρ : Rule) (s : Slot) : Prop := ∀ i : Inv, ρ.carrier s ≠ ρ.bring i

instance (ρ : Rule) (s : Slot) : Decidable (ρ.Excluded s) := by
  unfold Rule.Excluded; infer_instance

/-- The bridge's rule: Seifert genus `k − 1` vs quotient genus `g'`. -/
def ruleBridge : Rule := ⟨fun s => s.k - 1, Inv.qgenus⟩
/-- Seifert genus `k − 1` vs Prym dimension `4 − g'`. -/
def rulePrym : Rule := ⟨fun s => s.k - 1, fun i => 4 - i.qgenus⟩
/-- Invariant rank vs invariant rank: `rank H₁(F_k)^{±1} = k` vs `rank H₁(B)^ι = 2g'`. -/
def ruleInvRank : Rule := ⟨fun s => s.k, fun i => 2 * i.qgenus⟩
/-- Quotient genus vs quotient genus: `genus(F_k / ±1) = ⌊k/2⌋` vs `g'`. -/
def ruleQuotGenus : Rule := ⟨fun s => s.k / 2, Inv.qgenus⟩
/-- Anti-invariant rank vs anti-invariant rank: `k − 1` vs `8 − 2g'`. -/
def ruleAntiRank : Rule := ⟨fun s => s.k - 1, fun i => 8 - 2 * i.qgenus⟩

theorem ruleBridge_excluded : ∀ s : Slot, ruleBridge.Excluded s ↔ s = .H := by
  intro s; cases s <;> decide
theorem rulePrym_excluded : ∀ s : Slot, rulePrym.Excluded s ↔ s = .W := by
  intro s; cases s <;> decide
theorem ruleInvRank_excluded : ∀ s : Slot, ruleInvRank.Excluded s ↔ s = .Z := by
  intro s; cases s <;> decide
theorem ruleQuotGenus_excluded : ∀ s : Slot, ¬ ruleQuotGenus.Excluded s := by
  intro s; cases s <;> decide
theorem ruleAntiRank_excluded : ∀ s : Slot, ruleAntiRank.Excluded s := by
  intro s; cases s <;> decide

/-- **No forced exclusion.** For every slot `s` one of three natural rules excludes exactly `s`;
so the involution classes of Bring's surface, compared with carrier invariants, do not single out
`H`. -/
theorem no_forced_exclusion :
    ∀ s : Slot, ∃ ρ ∈ [ruleBridge, rulePrym, ruleInvRank], ∀ s' : Slot, ρ.Excluded s' ↔ s' = s := by
  intro s
  cases s
  · exact ⟨rulePrym, by simp, rulePrym_excluded⟩
  · exact ⟨ruleInvRank, by simp, ruleInvRank_excluded⟩
  · exact ⟨ruleBridge, by simp, ruleBridge_excluded⟩

/-- The like-with-like rules (same invariant on both sides) never exclude exactly `H`: the
invariant-rank rule excludes `Z`, quotient genus nothing, anti-invariant rank everything. -/
theorem like_with_like_never_H :
    ¬ (∀ s : Slot, ruleInvRank.Excluded s ↔ s = .H) ∧
      ¬ (∀ s : Slot, ruleQuotGenus.Excluded s ↔ s = .H) ∧
      ¬ (∀ s : Slot, ruleAntiRank.Excluded s ↔ s = .H) := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩
  · exact absurd ((h .H).mpr rfl) (by decide)
  · exact absurd ((h .H).mpr rfl) (ruleQuotGenus_excluded .H)
  · exact absurd ((h .W).mp (ruleAntiRank_excluded .W)) (by decide)

end QOU.StandardModel.InvolutionBridgeN12
