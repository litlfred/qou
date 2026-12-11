import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Card
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic

/-!
# QOU.Braiding — knot–particle correspondence (`prop:knot-particle-correspondence`)

For `V` the fundamental `U_q(sl₂)` module, the irreducible summands of `V^{⊗n}` are labelled
by the two-row partitions of `n` (q-Schur–Weyl duality, [jimbo1986]; an input, not formalised
here). There are `⌊n/2⌋ + 1` of them, while for `n ≥ 2` the closures of `n`-strand braids
realise infinitely many link types (the torus links `T(2, k)` are pairwise distinct; an input,
not formalised here). So no labelling of link types by summands exists.

Proved here: the two-row partitions of `n`, as the pairs `(a, b)` with `a + b = n`, `b ≤ a`,
number `⌊n/2⌋ + 1` (`card_twoRowPartitions`), and no map from them onto an infinite type is
surjective (`knot_particle_correspondence`). `TwoRowPartition n` is the same index set as a
`Fin` type, indexed by the second row.

The Markov trace is a weighted sum of the irreducible characters, `tr_M = Σ_λ y_λ χ_λ`, so every
summand contributes to the invariant of every closure.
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
    of link types. Closures of `n`-strand braids, `n ≥ 2`, include the torus
    links `T(2, k)` for every `k`, which are pairwise distinct. -/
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

/-- **`prop:knot-particle-correspondence`.** There are `⌊n/2⌋ + 1` two-row partitions of `n`,
    and no map from them onto an infinite type `K` is surjective. Read with `K` the link types
    of `n`-strand closures (infinite for `n ≥ 2`, an input) and the partitions as labels of the
    summands of `V^{⊗n}` (q-Schur–Weyl duality, an input), it says no summand labelling of link
    types exists. -/
theorem knot_particle_correspondence (n : ℕ) :
    (twoRowPartitions n).card = n / 2 + 1 ∧
      ∀ (K : Type*) [Infinite K] (f : twoRowPartitions n → K), ¬ Function.Surjective f := by
  refine ⟨card_twoRowPartitions n, fun K _ f hf => ?_⟩
  haveI := Finite.of_surjective f hf
  exact not_finite K

end QOU.Braiding
