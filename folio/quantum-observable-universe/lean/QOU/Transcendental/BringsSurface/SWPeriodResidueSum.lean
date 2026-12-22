/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.BringsSurface.SWBranchPosition
import QOU.Transcendental.MathlibExt.ResidueTheorem
import QOU.Transcendental.MathlibExt.ResidueTheorem.Exact
import QOU.Transcendental.MathlibExt.ResidueTheorem.SumZero
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Combinatorics.Enumerative.Partition

/-!
# The Seiberg–Witten period is a sum of residues

The Lean form of `prop:sw-period-residue-sum` (bean `qou-w8z3`). A meromorphic form on the `z`-line
is `f(z) dz` with `f` differentiable outside a finite set `P` and a residue `r p` at each `p ∈ P`. A
cycle that bounds a region containing exactly the poles in `E` is a closed curve with winding number
`1` around the poles in `E` and `0` around the others.

Archimedean step: T3 `sw_period_residue_sum`

-- Ref: [forster1981] Thm. 10.21.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Brings.SWPeriodResidueSum

open QOU.MathlibExt.ResidueTheorem QOU.Core.SWBranchLocus Polynomial

/-- Adding a part equal to `1`. -/
def addOne {n : ℕ} (p : Nat.Partition n) : Nat.Partition (n + 1) where
  parts := 1 ::ₘ p.parts
  parts_pos := fun h => by
    rcases Multiset.mem_cons.mp h with rfl | h
    exacts [one_pos, p.parts_pos h]
  parts_sum := by rw [Multiset.sum_cons, p.parts_sum, add_comm]

/-- The parts of the seven partitions of `5`. -/
def fiveParts : Fin 7 → Multiset ℕ :=
  ![{5}, {4, 1}, {3, 2}, {3, 1, 1}, {2, 2, 1}, {2, 1, 1, 1}, {1, 1, 1, 1, 1}]

/-- There are more than six partitions of every `n ≥ 5`. -/
theorem six_lt_card_partition {n : ℕ} (hn : 5 ≤ n) : 6 < Fintype.card (Nat.Partition n) := by
  induction n, hn using Nat.le_induction with
  | base =>
    have hpos : ∀ k, ∀ i ∈ fiveParts k, 0 < i := by decide
    have hsum : ∀ k, (fiveParts k).sum = 5 := by decide
    have hinj : Function.Injective fiveParts := by decide
    have := Fintype.card_le_of_injective
      (fun k => (⟨fiveParts k, fun h => hpos k _ h, hsum k⟩ : Nat.Partition 5))
      fun k l h => hinj (congrArg Nat.Partition.parts h)
    simpa using this
  | succ n _ ih =>
    refine ih.trans_le (Fintype.card_le_of_injective addOne fun p q h => ?_)
    exact Nat.Partition.ext ((Multiset.cons_inj_right 1).mp (congrArg Nat.Partition.parts h))

/-- **The Seiberg–Witten period is a sum of residues.**

1. `∮_γ f dz = 2πi ∑_{p ∈ E} Res_p f` for a closed curve `γ` that avoids the poles and has winding
   number `1` around those in `E` and `0` around the others.
2. The residues at all the poles sum to zero when `f dz` is a form on `ℙ¹(ℂ)` with no pole at
   infinity.
3. A derivative has residue zero at every pole.
4. The polynomial `Δ` of the branch points is palindromic, and has six distinct roots. Two of them
   are on the unit circle, exchanged by `z ↦ 1/z`, and `z + 1/z` is there the real root of `C`.
5. For `n ≥ 5` there are more than six partitions of `n`, so more than there are branch points. -/
theorem sw_period_residue_sum :
    (∀ (γ γ' : ℝ → ℂ) (a b : ℝ) (s : Set ℝ) (f : ℂ → ℂ) (P E : Finset ℂ) (r : ℂ → ℂ),
      IsClosedCurve γ γ' a b s → (∀ z ∉ P, DifferentiableAt ℂ f z) →
      (∀ p ∈ P, IsResidue f p (r p)) → (∀ t ∈ Set.Icc a b, γ t ∉ P) → E ⊆ P →
      (∀ p ∈ E, winding γ γ' a b p = 1) → (∀ p ∈ P, p ∉ E → winding γ γ' a b p = 0) →
      curveIntegral γ γ' a b f = 2 * Real.pi * Complex.I * ∑ p ∈ E, r p) ∧
    (∀ (f : ℂ → ℂ) (P : Finset ℂ) (r : ℂ → ℂ), (∀ z ∉ P, DifferentiableAt ℂ f z) →
      (∀ p ∈ P, IsResidue f p (r p)) → HolomorphicAtInfinity f → ∑ p ∈ P, r p = 0) ∧
    (∀ (g : ℂ → ℂ) (p : ℂ), MeromorphicAt g p → IsResidue (deriv g) p 0) ∧
    ((∀ z zi : ℂ, z * zi = 1 → z ^ 6 * branch zi = branch z) ∧
      (branchPoly : ℂ[X]).roots.toFinset.card = 6 ∧
      ∃ w₀ : ℝ, -2 < w₀ ∧ w₀ < -1 ∧ cubic w₀ = 0 ∧ (∀ w : ℝ, cubic w = 0 → w = w₀) ∧
        ∃ z₁ : ℂ, z₁ = ⟨w₀ / 2, Real.sqrt (1 - (w₀ / 2) ^ 2)⟩ ∧ ‖z₁‖ = 1 ∧ 0 < z₁.im ∧
          z₁ + z₁⁻¹ = (w₀ : ℂ) ∧
          branch z₁ = 0 ∧ branch ((starRingEnd ℂ) z₁) = 0 ∧
          ∀ z : ℂ, branch z = 0 → ‖z‖ = 1 → z = z₁ ∨ z = (starRingEnd ℂ) z₁) ∧
    ∀ n, 5 ≤ n → 6 < Fintype.card (Nat.Partition n) := by
  refine ⟨?_, fun f P r => sum_residues_eq_zero, fun g p => isResidue_deriv,
    ⟨branch_palindromic, ?_, SWBranchPosition.branch_points_on_unit_circle⟩,
    fun n => six_lt_card_partition⟩
  · intro γ γ' a b s f P E r h hd hr hP hE h1 h0
    rw [residue_theorem h hd hr hP, ← Finset.sum_subset hE fun p hp hpE => by
      rw [h0 p hp hpE, zero_mul]]
    congr 1
    exact Finset.sum_congr rfl fun p hp => by rw [h1 p hp, one_mul]
  · have hsep : (branchPoly : ℂ[X]).Separable :=
      branchPoly_separable (isUnit_iff_ne_zero.mpr (by norm_num))
    rw [Multiset.toFinset_card_of_nodup (nodup_roots hsep),
      splits_iff_card_roots.mp (IsAlgClosed.splits _)]
    unfold branchPoly
    compute_degree!

end QOU.Transcendental.Brings.SWPeriodResidueSum
