import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Card
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic
import BraidKnotOctonion.BraidClosureLinkTypes

/-!
# QOU.Braiding — knot–particle correspondence (`prop:knot-particle-correspondence`)

For `V` the fundamental `U_q(sl₂)` module, the irreducible summands of `V^{⊗n}` are labelled
by the two-row partitions of `n` (`prop:knot-eigenbasis-complete`).

* `card_twoRowPartitions`: there are `⌊n/2⌋ + 1` of them, as the pairs `(a, b)` with `a + b = n`,
  `b ≤ a`. `TwoRowPartition n` is the same index set as a `Fin` type, indexed by the second row.
* `infinite_closureTypes` (`BraidKnotOctonion.BraidClosureLinkTypes`): for `n ≥ 2` the closures of
  braids on `n` strands have infinitely many link types.
* `jones_eq_sum_characters`: the Jones polynomial of a closed braid is a sum over the blocks of the
  Hecke algebra; the weight of a block is a unit if its shape has at most two rows, and `0`
  otherwise.
* `knot_particle_correspondence`: these together. No map from the two-row partitions onto the link
  types of the closures is surjective, and every summand has a nonzero weight in the invariant.

## Base ring (§7c)

The first two statements have no ring. The third is over any nontrivial commutative ring in which
`q` and every `1 - q^m`, `m ≠ 0`, are units.

-- Ref: [jones1987] §3–§4
-/

namespace QOU.Braiding

/-- Two-row partitions of `n`: pairs `(a, b)` with `a ≥ b` and `a + b = n`,
    indexed by the second row `b ≤ n / 2`. These label the irreducible summands
    of `V^{⊗n}` for `V` the fundamental `U_q(sl₂)` module. -/
def TwoRowPartition (n : ℕ) : Type := Fin (n / 2 + 1)

instance (n : ℕ) : Fintype (TwoRowPartition n) := inferInstanceAs (Fintype (Fin _))
instance (n : ℕ) : Finite (TwoRowPartition n) := inferInstanceAs (Finite (Fin _))

/-- The row lengths of the partition with second row `b`. -/
def TwoRowPartition.rows {n : ℕ} (b : TwoRowPartition n) : ℕ × ℕ :=
  (n - (b : Fin _).val, (b : Fin _).val)

theorem TwoRowPartition.rows_valid {n : ℕ} (b : TwoRowPartition n) :
    b.rows.1 + b.rows.2 = n ∧ b.rows.2 ≤ b.rows.1 := by
  have hb : (b : Fin (n / 2 + 1)).val ≤ n / 2 := Nat.lt_succ_iff.mp b.isLt
  unfold TwoRowPartition.rows
  constructor <;> omega

theorem card_twoRowPartition (n : ℕ) : Fintype.card (TwoRowPartition n) = n / 2 + 1 :=
  Fintype.card_fin _

/-- **No bijection.** A finite set of summands cannot map onto an infinite set
    of link types. Closures of `n`-strand braids, `n ≥ 2`, have infinitely
    many link types. -/
theorem no_surjection_onto_infinite (n : ℕ) (K : Type*) [Infinite K]
    (f : TwoRowPartition n → K) : ¬ Function.Surjective f := fun hf =>
  haveI := Finite.of_surjective f hf; not_finite K

/-- The two-row partitions of `n`, as pairs `(a, b)` with `a + b = n` and `b ≤ a`. -/
def twoRowPartitions (n : ℕ) : Finset (ℕ × ℕ) :=
  (Finset.antidiagonal n).filter (fun p => p.2 ≤ p.1)

/-- **Counting the two-row partitions.** `(n - j, j)` for `0 ≤ j ≤ ⌊n/2⌋` are exactly the
    two-row partitions of `n`, so there are `⌊n/2⌋ + 1` of them. -/
theorem card_twoRowPartitions (n : ℕ) : (twoRowPartitions n).card = n / 2 + 1 := by
  rw [← Finset.card_range (n / 2 + 1)]
  symm
  apply Finset.card_nbij' (fun j => (n - j, j)) (fun p => p.2)
  · intro j hj
    simp only [Finset.coe_range, Set.mem_Iio] at hj
    simp only [twoRowPartitions, Finset.coe_filter, Finset.mem_antidiagonal, Set.mem_setOf_eq]
    omega
  · intro p hp
    simp only [twoRowPartitions, Finset.coe_filter, Finset.mem_antidiagonal,
      Set.mem_setOf_eq] at hp
    simp only [Finset.coe_range, Set.mem_Iio]
    omega
  · intro j _
    rfl
  · intro p hp
    simp only [twoRowPartitions, Finset.coe_filter, Finset.mem_antidiagonal,
      Set.mem_setOf_eq] at hp
    ext
    · simp only; omega
    · rfl

section Invariant

open QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.JonesPolynomialClosure PLDiagram
open QOU.SchurWeyl.BraidClosureLinkTypes
open QOU.Torsion.MassTraceMarkov (signedLength)

/-- **Every two-row block enters the invariant of every closure.** There is a function on link
diagrams with the defining properties of the Jones polynomial, and any such function is, on the
closure of a braid on `m + 1` strands, the sum over the blocks `ν` of `[2]^m q^{-2w} w_ν` times the character of `ν`; `w_ν` is a unit when
`ν` has at most two rows and `0` otherwise. -/
theorem jones_eq_sum_characters {R : Type*} [CommRing R] [Nontrivial R] (q : Rˣ)
    (hq : GenericUnits (q : R)) :
    ∃ w : ℕ → YoungDiagram → R,
      (∀ m ν, (0 < ν.rowLen 2 → w m ν = 0) ∧ (ν.rowLen 2 = 0 → IsUnit (w m ν))) ∧
      (∃ V : Bundled.{0} → R, IsJones q V) ∧
      ∀ V : Bundled.{0} → R, IsJones q V → ∀ (m : ℕ) (β : List (Fin m × Bool)),
        V (bc β) = ((q : R) + (↑q⁻¹ : R)) ^ m * ((q ^ (-(2 * signedLength β)) : Rˣ) : R)
          * ∑ ν : {ν : YoungDiagram // ν.cells.card = m + 1}, w m ν.1
            * (SeminormalRep.seminormalRepOf (q : R) (↑q⁻¹ : R) (Units.mul_inv q) hq m ν.2
                (heckeWord (q : R) (↑q⁻¹ : R) β)).trace := by
  obtain ⟨T, -, ht, hw, -⟩ := jones_markov_trace_closure q hq
  refine ⟨fun n ν => _, hw,
    ⟨stateSum q, isJones_stateSum q (JonesMarkovTrace.isUnit_two (q : R) (↑q⁻¹ : R)
      (Units.mul_inv q) hq)⟩, fun V hV m β => ?_⟩
  rw [jones_eq_trace hV (JonesMarkovTrace.isUnit_two (q : R) (↑q⁻¹ : R) (Units.mul_inv q) hq)
    (isUnit_sub_inv hq).mem_nonZeroDivisors T β, ht]

/-- **`prop:knot-particle-correspondence`.** There are `⌊n/2⌋ + 1` two-row partitions of `n`. For
`n = m + 2` strands the link types of braid closures are infinitely many, so no map from the two-row
partitions of `n` to them is surjective. And every two-row block has a unit weight in the Jones
polynomial of every closure, every other block weight `0`. -/
theorem knot_particle_correspondence {R : Type*} [CommRing R] [Nontrivial R] (q : Rˣ)
    (hq : GenericUnits (q : R)) :
    (∀ n, (twoRowPartitions n).card = n / 2 + 1) ∧
    (∀ m, (closureTypes (m + 1)).Infinite ∧
      ∀ f : twoRowPartitions (m + 2) → closureTypes (m + 1), ¬ Function.Surjective f) ∧
    ∃ w : ℕ → YoungDiagram → R,
      (∀ m ν, (0 < ν.rowLen 2 → w m ν = 0) ∧ (ν.rowLen 2 = 0 → IsUnit (w m ν))) ∧
      (∃ V : Bundled.{0} → R, IsJones q V) ∧
      ∀ V : Bundled.{0} → R, IsJones q V → ∀ (m : ℕ) (β : List (Fin m × Bool)),
        V (bc β) = ((q : R) + (↑q⁻¹ : R)) ^ m * ((q ^ (-(2 * signedLength β)) : Rˣ) : R)
          * ∑ ν : {ν : YoungDiagram // ν.cells.card = m + 1}, w m ν.1
            * (SeminormalRep.seminormalRepOf (q : R) (↑q⁻¹ : R) (Units.mul_inv q) hq m ν.2
                (heckeWord (q : R) (↑q⁻¹ : R) β)).trace := by
  refine ⟨card_twoRowPartitions, fun m => ⟨infinite_closureTypes m, fun f hf => ?_⟩,
    jones_eq_sum_characters q hq⟩
  haveI := (infinite_closureTypes m).to_subtype
  haveI := Finite.of_surjective f hf
  exact not_finite (closureTypes (m + 1))

end Invariant

end QOU.Braiding
