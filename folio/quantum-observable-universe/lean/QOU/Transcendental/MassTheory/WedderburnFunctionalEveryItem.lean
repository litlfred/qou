import HeckeTemperleyLieb.CrossingChain
import BraidKnotOctonion.HeckeExtremalBlocks
import BraidKnotOctonion.BoundedTableauCount
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The three-invariant Wedderburn functional: every item

`A = R[σ]/((σ - q)(σ + q⁻¹))` is `CrossingAlg q qi`, over any commutative ring `R` with
`q · qi = 1`. For a word `X₁, …, X_m` in `A` and a position `i`, `chainAt` is the product of the
letters after `i` and `chainMat` the product of their transfer matrices.

The logarithms are read at a ring homomorphism `ψ : R →+* ℝ`; everything before them is an identity
over `R`.

Archimedean step: T1 wedderburn_functional_every_item
-/

namespace QOU.WedderburnFunctional

open QOU.HeckeTemperleyLieb.CrossingChain QOU.SchurWeyl QOU.Mathlib QOU.BraidKnot.CellModuleRowColumn

variable {R : Type*} [CommRing R] {q qi : R}

/-- The chained element `X_(i) = ∏_{j > i} X_j` (positions counted from `0`). -/
def chainAt (Xs : List (CrossingAlg q qi)) (i : ℕ) : CrossingAlg q qi := (Xs.drop (i + 1)).prod

/-- The chained transfer matrix `M_i = ∏_{j > i} T(X_j)`. -/
def chainMat (Xs : List (CrossingAlg q qi)) (i : ℕ) : Module.End R (R × R) :=
  ((Xs.drop (i + 1)).map transfer).prod

theorem chainMat_eq (Xs : List (CrossingAlg q qi)) (i : ℕ) : chainMat Xs i = transfer (chainAt Xs i) :=
  transfer_prod _

/-- The quantum integer `[3]_q = q² + 1 + q⁻²`. -/
def three (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- `Φ₁ = Σ_i ln|z (M_i)₁₂ + (M_i)₂₂|`. -/
noncomputable def phi1 (ψ : R →+* ℝ) (z : R) (Xs : List (CrossingAlg q qi)) : ℝ :=
  ∑ i ∈ Finset.range Xs.length, Real.log |ψ (z * (chainMat Xs i (0, 1)).1 + (chainMat Xs i (0, 1)).2)|

/-- `Φ₂ = Σ_i ln|det M_i|`. -/
noncomputable def phi2 (ψ : R →+* ℝ) (Xs : List (CrossingAlg q qi)) : ℝ :=
  ∑ i ∈ Finset.range Xs.length, Real.log |ψ (chainMat Xs i).det|

/-- `Φ₃ = Σ_i ln|λ_i^sym / λ_i^alt|`. -/
noncomputable def phi3 (ψ : R →+* ℝ) (hqi : q * qi = 1) (Xs : List (CrossingAlg q qi)) : ℝ :=
  ∑ i ∈ Finset.range Xs.length, Real.log |ψ (epsSym hqi (chainAt Xs i)) / ψ (epsAlt hqi (chainAt Xs i))|

/-- **The three-invariant Wedderburn functional, every item.** Let `q · qi = 1` in a commutative ring.

1. The transfer matrix is multiplicative and `M_i = T(X_(i))`. The two characters are algebra maps with
   `σ ↦ q` and `σ ↦ -q⁻¹`, and they are the restrictions of the blocks `(n+1)` and `(1^{n+1})` of the
   Hecke algebra, which are one-dimensional.
2. `(q, 1)` and `(-1, q)` are eigenvectors of `M_i` with eigenvalues `λ^sym`, `λ^alt`; the determinant is
   their product and the trace their sum.
3. `τ_z(X_(i)) = z (M_i)₁₂ + (M_i)₂₂`, and `τ_z` is the restriction of every Markov trace with parameter `z`.
4. At a real point where the eigenvalues do not vanish, the three sums of logarithms are the Markov
   readout, the sum and the difference of the two block readouts, and `Φ₂ ± Φ₃` are twice the block readouts.
5. `[3] h = q³ - q⁻³`, `h² = [3] - 3` and `2 h² - 2 [3] + 6 = 0`.
6. For generic `q` the Hecke algebra on `n + 1` strands is the product of one matrix block for each
   partition of `n + 1`; for three strands these are `(3)`, `(2,1)`, `(1,1,1)`, of sizes `1`, `2`, `1`.
7. For `N ≥ 4` the partitions `(N-2, 2)` and `(N-2, 1, 1)` are none of `(N)`, `(N-1, 1)`, `(1^N)`. -/
theorem wedderburn_functional_every_item (hqi : q * qi = 1) (z : R) (Xs : List (CrossingAlg q qi)) :
    ((∀ X Y : CrossingAlg q qi, transfer (X * Y) = transfer X * transfer Y) ∧
      (∀ i, chainMat Xs i = transfer (chainAt Xs i)) ∧
      epsSym hqi (crossing q qi) = q ∧ epsAlt hqi (crossing q qi) = -qi ∧
      ∀ (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (k : Fin n) (X : CrossingAlg q qi),
        (Fintype.card (StandardYoungTableau (partitionShape (rowPart n))) = 1 ∧
          heckeProductOf q qi hqi hq2 n (toHecke hqi n k X) (rowPart n) = algebraMap R _ (epsSym hqi X)) ∧
        Fintype.card (StandardYoungTableau (partitionShape (colPart n))) = 1 ∧
          heckeProductOf q qi hqi hq2 n (toHecke hqi n k X) (colPart n) = algebraMap R _ (epsAlt hqi X)) ∧
    (∀ i, chainMat Xs i (q, 1) = epsSym hqi (chainAt Xs i) • ((q, 1) : R × R) ∧
      chainMat Xs i (-1, q) = epsAlt hqi (chainAt Xs i) • ((-1, q) : R × R) ∧
      (chainMat Xs i).det = epsSym hqi (chainAt Xs i) * epsAlt hqi (chainAt Xs i) ∧
      LinearMap.trace R (R × R) (chainMat Xs i) = epsSym hqi (chainAt Xs i) + epsAlt hqi (chainAt Xs i)) ∧
    ((∀ i, markov z (chainAt Xs i) = z * (chainMat Xs i (0, 1)).1 + (chainMat Xs i (0, 1)).2) ∧
      ∀ (T : HeckeCoset.MarkovTraceFamily R q qi z) (n : ℕ) (k : Fin n) (X : CrossingAlg q qi),
        T.tr n (toHecke hqi n k X) = markov z X) ∧
    (∀ ψ : R →+* ℝ, (∀ i < Xs.length, ψ (epsSym hqi (chainAt Xs i)) ≠ 0 ∧ ψ (epsAlt hqi (chainAt Xs i)) ≠ 0) →
      phi1 ψ z Xs = ∑ i ∈ Finset.range Xs.length, Real.log |ψ (markov z (chainAt Xs i))| ∧
      phi2 ψ Xs = ∑ i ∈ Finset.range Xs.length,
        (Real.log |ψ (epsSym hqi (chainAt Xs i))| + Real.log |ψ (epsAlt hqi (chainAt Xs i))|) ∧
      phi3 ψ hqi Xs = ∑ i ∈ Finset.range Xs.length,
        (Real.log |ψ (epsSym hqi (chainAt Xs i))| - Real.log |ψ (epsAlt hqi (chainAt Xs i))|) ∧
      phi2 ψ Xs + phi3 ψ hqi Xs
        = 2 * ∑ i ∈ Finset.range Xs.length, Real.log |ψ (epsSym hqi (chainAt Xs i))| ∧
      phi2 ψ Xs - phi3 ψ hqi Xs
        = 2 * ∑ i ∈ Finset.range Xs.length, Real.log |ψ (epsAlt hqi (chainAt Xs i))|) ∧
    (three q qi * (q - qi) = q ^ 3 - qi ^ 3 ∧ (q - qi) ^ 2 = three q qi - 3 ∧
      2 * (q - qi) ^ 2 + -2 * three q qi + 6 = 0) ∧
    ((∀ (hq2 : GenericParameter.GenericUnits q) (n : ℕ),
        (∀ lam lam' : Nat.Partition (n + 1), lam ≠ lam' →
          ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m)) →
        Function.Bijective (heckeProductOf q qi hqi hq2 n)) ∧
      ∀ p : Nat.Partition 3,
        (p.parts = {3} ∧ Fintype.card (StandardYoungTableau (partitionShape p)) = 1) ∨
        (p.parts = {2, 1} ∧ Fintype.card (StandardYoungTableau (partitionShape p)) = 2) ∨
        (p.parts = {1, 1, 1} ∧ Fintype.card (StandardYoungTableau (partitionShape p)) = 1)) ∧
    ∀ N : ℕ, 4 ≤ N → ∀ s : Multiset ℕ, s = {N - 2, 2} ∨ s = {N - 2, 1, 1} →
      (∃ p : Nat.Partition N, p.parts = s) ∧
        s ≠ {N} ∧ s ≠ {N - 1, 1} ∧ s ≠ Multiset.replicate N 1 := by
  have hh : (q - qi) ^ 2 = three q qi - 3 := by unfold three; linear_combination -2 * hqi
  refine ⟨⟨transfer_mul, chainMat_eq Xs, lift_crossing _ _, lift_crossing _ _, fun hq2 n k X => ?_⟩, fun i => ?_,
    ⟨fun i => ?_, fun T n k X => tr_toHecke hqi T n k X⟩, fun ψ hψ => ?_, ⟨?_, hh, ?_⟩,
    ⟨fun hq2 n hsep => heckeProductOf_bijective q qi hqi hq2 n hsep, fun p => ?_⟩,
    fun N hN s hs => HeckeExtremalBlocks.further_partitions N hN s hs⟩
  · obtain ⟨⟨a, b⟩, c, d⟩ := HeckeExtremalBlocks.extremal_blocks q qi hqi hq2 n k
    refine ⟨⟨a, ?_⟩, c, ?_⟩
    · rw [toHecke_apply, map_add, map_smul, map_smul, map_one, Pi.add_apply, Pi.smul_apply, Pi.smul_apply, b,
        Pi.one_apply, epsSym_apply, map_add, map_mul, Algebra.smul_def, Algebra.smul_def, mul_one]
    · rw [toHecke_apply, map_add, map_smul, map_smul, map_one, Pi.add_apply, Pi.smul_apply, Pi.smul_apply, d,
        Pi.one_apply, epsAlt_apply, show X.re - X.im * qi = X.im * -qi + X.re by ring, map_add, map_mul, Algebra.smul_def,
        Algebra.smul_def, mul_one]
  · rw [chainMat_eq]
    exact ⟨transfer_sym_vec hqi _, transfer_alt_vec hqi _, det_transfer hqi _, trace_transfer hqi _⟩
  · rw [chainMat_eq]; exact markov_eq z _
  · have h2 : phi2 ψ Xs = ∑ i ∈ Finset.range Xs.length,
        (Real.log |ψ (epsSym hqi (chainAt Xs i))| + Real.log |ψ (epsAlt hqi (chainAt Xs i))|) :=
      Finset.sum_congr rfl fun i hi => by
        obtain ⟨a, b⟩ := hψ i (Finset.mem_range.1 hi)
        rw [chainMat_eq, det_transfer hqi, map_mul, abs_mul, Real.log_mul (abs_ne_zero.2 a) (abs_ne_zero.2 b)]
    have h3 : phi3 ψ hqi Xs = ∑ i ∈ Finset.range Xs.length,
        (Real.log |ψ (epsSym hqi (chainAt Xs i))| - Real.log |ψ (epsAlt hqi (chainAt Xs i))|) :=
      Finset.sum_congr rfl fun i hi => by
        obtain ⟨a, b⟩ := hψ i (Finset.mem_range.1 hi)
        rw [abs_div, Real.log_div (abs_ne_zero.2 a) (abs_ne_zero.2 b)]
    refine ⟨Finset.sum_congr rfl fun i _ => by rw [chainMat_eq, ← markov_eq], h2, h3, ?_, ?_⟩
    · rw [h2, h3, ← Finset.sum_add_distrib, Finset.mul_sum]
      exact Finset.sum_congr rfl fun i _ => by ring
    · rw [h2, h3, ← Finset.sum_sub_distrib, Finset.mul_sum]
      exact Finset.sum_congr rfl fun i _ => by ring
  · unfold three; linear_combination (qi - q) * hqi
  · rw [hh]; ring
  · have ha : (⟨{3}, by simp, by simp⟩ : Nat.Partition 3).parts = {3} := rfl
    have hb : (⟨{2, 1}, by simp, by simp⟩ : Nat.Partition 3).parts = {2, 1} := rfl
    have hc : (⟨{1, 1, 1}, by simp, by simp⟩ : Nat.Partition 3).parts = {1, 1, 1} := rfl
    rcases TableauCount.partition_three p with h | h | h
    · exact Or.inl ⟨h, (TableauCount.card_standard_three h hb hc).1⟩
    · exact Or.inr (Or.inl ⟨h, (TableauCount.card_standard_three ha h hc).2.1⟩)
    · exact Or.inr (Or.inr ⟨h, (TableauCount.card_standard_three ha hb h).2.2⟩)

end QOU.WedderburnFunctional
