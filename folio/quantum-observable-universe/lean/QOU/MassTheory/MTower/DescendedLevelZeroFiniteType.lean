import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Descended level zero in finite type: the unknot test forces a stationary tower (`qou-m2tr`)

`conj:descended-level-zero` asks that every transient part of the jet tower be traceless.
For the unknot the transient trace at level `n + 1` is the quantum dimension of the jet
complement `Ω_n` (block `descended-level-zero-commutative-model`). Here `Ω_n` is a finite
object of `Rep U_q(sl₂)`, written by its multiplicities `m k` of the simple `V_k`, whose
quantum dimension is `[k+1]_q = ∑_{j ≤ k} q^(k - 2j)`.

Main result (`qdimOf_eq_zero_iff`): over an ordered field and for `q > 0`, the quantum
dimension `∑ m_k [k+1]_q` vanishes iff every multiplicity is zero. So in finite type the
unknot test holds at level `n + 1` iff `Ω_n = 0`, i.e. iff the tower is stationary there.
This generalises the commutative computation `dim_q Ω¹ = dim G · dim_q A` of the block to
every finite jet complement; it does not touch the regularised (infinite) algebra.

No `sorry`, no custom axiom, no measured value.
-/

namespace QOU.MassTheory.MTower.DescendedLevelZeroFiniteType

open Finset

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The balanced quantum integer `[n]_q = ∑_{j < n} q^(n - 1 - 2j)`, written with `zpow`. -/
def qint (q : K) (n : ℕ) : K :=
  ∑ j ∈ range n, q ^ ((n : ℤ) - 1 - 2 * (j : ℤ))

theorem qint_pos {q : K} (hq : 0 < q) {n : ℕ} (hn : 0 < n) : 0 < qint q n := by
  unfold qint
  apply Finset.sum_pos
  · intro j _
    exact zpow_pos hq _
  · exact ⟨0, by simp [hn]⟩

/-- Quantum dimension of the finite object `⊕_{k ∈ s} V_k^{m k}`. -/
def qdimOf (q : K) (s : Finset ℕ) (m : ℕ → ℕ) : K :=
  ∑ k ∈ s, (m k : K) * qint q (k + 1)

theorem qdimOf_nonneg {q : K} (hq : 0 < q) (s : Finset ℕ) (m : ℕ → ℕ) :
    0 ≤ qdimOf q s m := by
  unfold qdimOf
  exact Finset.sum_nonneg fun k _ =>
    mul_nonneg (Nat.cast_nonneg _) (qint_pos hq (Nat.succ_pos k)).le

/-- **Finite type.** The quantum dimension of a finite `U_q(sl₂)` object vanishes at
`q > 0` iff the object is zero. -/
theorem qdimOf_eq_zero_iff {q : K} (hq : 0 < q) (s : Finset ℕ) (m : ℕ → ℕ) :
    qdimOf q s m = 0 ↔ ∀ k ∈ s, m k = 0 := by
  constructor
  · intro h k hk
    have hterm := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ =>
      mul_nonneg (Nat.cast_nonneg (m i)) (qint_pos hq (Nat.succ_pos i)).le)).1 h k hk
    rcases mul_eq_zero.1 hterm with h1 | h1
    · exact_mod_cast h1
    · exact absurd h1 (qint_pos hq (Nat.succ_pos k)).ne'
  · intro h
    unfold qdimOf
    exact Finset.sum_eq_zero fun k hk => by simp [h k hk]

/-- **Unknot test in finite type.** If the unknot's transient trace at level `n + 1`,
`dim_q Ω_n`, vanishes, then `Ω_n = 0`: the jet tower is stationary at that level. -/
theorem unknot_transient_zero_forces_stationary {q : K} (hq : 0 < q)
    (s : Finset ℕ) (m : ℕ → ℕ) (htr : qdimOf q s m = 0) : ∀ k ∈ s, m k = 0 :=
  (qdimOf_eq_zero_iff hq s m).1 htr

end QOU.MassTheory.MTower.DescendedLevelZeroFiniteType
