import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.InfinitelyManyNonzero
import QOU.BraidsAndKnots.KnotTheory
import QOU.BraidsAndKnots.KnotRegistry
import QOU.LiftingDescent.YekutieliTriple
import QOU.MassTheory.ArchimedeanMassFormula
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `HyperbolicVolumeTranscendence`, step 6 of 7: `implies_single_irrational`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 implies_single_irrational
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

/-- **Algebraic independence implies irrationality of each volume.**

    The proof is a 2-monomial contradiction: if `vol_v = (r : ℝ)` for some
    `r : ℚ`, then the polynomial `P(v) = v − r` (support `{(1,0,0),(0,0,0)}`
    resp. the appropriate unit index) gives a nontrivial zero polynomial
    relation, contradicting `HyperbolicVolumeIndependence.no_relation`.

    Note: `BorelZagierQOU` alone is insufficient for this implication.
    ℚ-linear independence of {vol_4_1, vol_5_2, vol_B3} does not exclude the
    possibility that some volume equals a rational (counterexample: {1, π, e}
    is ℚ-linearly independent yet 1 ∈ ℚ).  Algebraic independence is needed,
    and is the correct hypothesis here.

    Ref: [zagier1986] https://doi.org/10.1007/BFb0084581 -/
theorem implies_single_irrational
    [hvi : HyperbolicVolumeIndependence] : SingleVolumeIrrational where
  vol_4_1_irrational := by
    -- Ref: [zagier1986] https://doi.org/10.1007/BFb0084581
    -- Suppose vol_4_1 = (r : ℝ).  Witness: S = {(1,0,0),(0,0,0)}, f = [1, -r].
    -- Then S.sum f = vol_4_1 - r = 0. no_relation gives f = 0. But f(1,0,0) = 1. ↯
    simp only [Irrational, Set.mem_range, not_exists]
    intro r hr
    -- hr : (↑r : ℝ) = vol_4_1
    let S : Finset (ℕ × ℕ × ℕ) :=
      {((1 : ℕ), (0 : ℕ), (0 : ℕ)), ((0 : ℕ), (0 : ℕ), (0 : ℕ))}
    let f : ℕ × ℕ × ℕ → ℚ := fun ijk =>
      if ijk = ((1 : ℕ), 0, 0) then 1
      else if ijk = ((0 : ℕ), 0, 0) then -r
      else 0
    have hmem : ((1 : ℕ), (0 : ℕ), (0 : ℕ)) ∉
        ({((0 : ℕ), (0 : ℕ), (0 : ℕ))} : Finset _) := by decide
    have hsupp : ∀ ijk, ijk ∉ S → f ijk = 0 := by
      intro ijk hijk
      simp only [S, Finset.mem_insert, Finset.mem_singleton] at hijk
      push_neg at hijk
      simp only [f, if_neg hijk.1, if_neg hijk.2]
    have hsum : S.sum (fun ijk =>
        (f ijk : ℝ) * vol_4_1 ^ ijk.1 * vol_5_2 ^ ijk.2.1 * vol_B3 ^ ijk.2.2) = 0 := by
      simp only [S, Finset.sum_insert hmem, Finset.sum_singleton,
                 f,
                 if_neg (show ¬ ((0 : ℕ), (0 : ℕ), (0 : ℕ)) = ((1 : ℕ), 0, 0) from by decide),
                 pow_zero, pow_one, mul_one]
      push_cast
      linarith
    have hall := hvi.no_relation S f hsupp hsum
    have h1 := hall ((1 : ℕ), 0, 0)
    simp only [f, if_pos rfl] at h1
    exact absurd h1 one_ne_zero
  vol_5_2_irrational := by
    -- Ref: [zagier1986] https://doi.org/10.1007/BFb0084581
    -- Suppose vol_5_2 = (r : ℝ).  Witness: S = {(0,1,0),(0,0,0)}, f = [1, -r].
    simp only [Irrational, Set.mem_range, not_exists]
    intro r hr
    let S : Finset (ℕ × ℕ × ℕ) :=
      {((0 : ℕ), (1 : ℕ), (0 : ℕ)), ((0 : ℕ), (0 : ℕ), (0 : ℕ))}
    let f : ℕ × ℕ × ℕ → ℚ := fun ijk =>
      if ijk = ((0 : ℕ), 1, 0) then 1
      else if ijk = ((0 : ℕ), 0, 0) then -r
      else 0
    have hmem : ((0 : ℕ), (1 : ℕ), (0 : ℕ)) ∉
        ({((0 : ℕ), (0 : ℕ), (0 : ℕ))} : Finset _) := by decide
    have hsupp : ∀ ijk, ijk ∉ S → f ijk = 0 := by
      intro ijk hijk
      simp only [S, Finset.mem_insert, Finset.mem_singleton] at hijk
      push_neg at hijk
      simp only [f, if_neg hijk.1, if_neg hijk.2]
    have hsum : S.sum (fun ijk =>
        (f ijk : ℝ) * vol_4_1 ^ ijk.1 * vol_5_2 ^ ijk.2.1 * vol_B3 ^ ijk.2.2) = 0 := by
      simp only [S, Finset.sum_insert hmem, Finset.sum_singleton,
                 f,
                 if_neg (show ¬ ((0 : ℕ), (0 : ℕ), (0 : ℕ)) = ((0 : ℕ), 1, 0) from by decide),
                 pow_zero, pow_one, mul_one]
      push_cast
      linarith
    have hall := hvi.no_relation S f hsupp hsum
    have h1 := hall ((0 : ℕ), 1, 0)
    simp only [f, if_pos rfl] at h1
    exact absurd h1 one_ne_zero
  vol_B3_irrational := by
    -- Ref: [zagier1986] https://doi.org/10.1007/BFb0084581
    -- Suppose vol_B3 = (r : ℝ).  Witness: S = {(0,0,1),(0,0,0)}, f = [1, -r].
    simp only [Irrational, Set.mem_range, not_exists]
    intro r hr
    let S : Finset (ℕ × ℕ × ℕ) :=
      {((0 : ℕ), (0 : ℕ), (1 : ℕ)), ((0 : ℕ), (0 : ℕ), (0 : ℕ))}
    let f : ℕ × ℕ × ℕ → ℚ := fun ijk =>
      if ijk = ((0 : ℕ), 0, 1) then 1
      else if ijk = ((0 : ℕ), 0, 0) then -r
      else 0
    have hmem : ((0 : ℕ), (0 : ℕ), (1 : ℕ)) ∉
        ({((0 : ℕ), (0 : ℕ), (0 : ℕ))} : Finset _) := by decide
    have hsupp : ∀ ijk, ijk ∉ S → f ijk = 0 := by
      intro ijk hijk
      simp only [S, Finset.mem_insert, Finset.mem_singleton] at hijk
      push_neg at hijk
      simp only [f, if_neg hijk.1, if_neg hijk.2]
    have hsum : S.sum (fun ijk =>
        (f ijk : ℝ) * vol_4_1 ^ ijk.1 * vol_5_2 ^ ijk.2.1 * vol_B3 ^ ijk.2.2) = 0 := by
      simp only [S, Finset.sum_insert hmem, Finset.sum_singleton,
                 f,
                 if_neg (show ¬ ((0 : ℕ), (0 : ℕ), (0 : ℕ)) = ((0 : ℕ), 0, 1) from by decide),
                 pow_zero, pow_one, mul_one]
      push_cast
      linarith
    have hall := hvi.no_relation S f hsupp hsum
    have h1 := hall ((0 : ℕ), 0, 1)
    simp only [f, if_pos rfl] at h1
    exact absurd h1 one_ne_zero


end QOU.Archimedean
