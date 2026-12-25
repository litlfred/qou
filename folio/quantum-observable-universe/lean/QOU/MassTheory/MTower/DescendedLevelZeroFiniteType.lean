import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Descended level zero in finite type: the unknot test forces a stationary tower (`qou-m2tr`)

`conj:descended-level-zero` asks that every transient part of the jet tower be traceless.
For the unknot the transient trace at level `n + 1` is the quantum dimension of the jet
complement `Ω_n` (block `descended-level-zero-commutative-model`). Here `Ω_n` is a finite
object of `Rep U_q(sl₂)`, written by its multiplicities `m k` of the simple `V_k`, whose
quantum dimension is `[k+1]_q = ∑_{j ≤ k} q^(k - 2j)`.

Main result (`qdimOf_eq_zero_iff`): over a strictly ordered commutative ring, for a
unit `q > 0` with inverse `q'` (`q * q' = 1`), the quantum
dimension `∑ m_k [k+1]_q` vanishes iff every multiplicity is zero. So in finite type the
unknot test holds at level `n + 1` iff `Ω_n = 0`, i.e. iff the tower is stationary there.
This generalises the commutative computation `dim_q Ω¹ = dim G · dim_q A` of the block to
every finite jet complement; it does not touch the regularised (infinite) algebra.

No `sorry`, no custom axiom, no measured value.
-/

namespace QOU.MassTheory.MTower.DescendedLevelZeroFiniteType

open Finset

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The inverse `q'` of a positive unit `q` is positive. -/
theorem inv_pos_of_mul_eq_one {q q' : K} (hq : 0 < q) (hqq : q * q' = 1) : 0 < q' := by
  by_contra h
  push_neg at h
  nlinarith

/-- The balanced quantum integer `[n]_q = ∑_{j < n} q^(n - 1 - 2j)`, written ring-first as
`∑_{j < n} q^(n - 1 - j) q'^j` with `q'` the inverse of `q`. -/
def qint (q q' : K) (n : ℕ) : K :=
  ∑ j ∈ range n, q ^ (n - 1 - j) * q' ^ j

theorem qint_pos {q q' : K} (hq : 0 < q) (hqq : q * q' = 1) {n : ℕ} (hn : 0 < n) :
    0 < qint q q' n := by
  unfold qint
  apply Finset.sum_pos
  · intro j _
    exact mul_pos (pow_pos hq _) (pow_pos (inv_pos_of_mul_eq_one hq hqq) _)
  · exact ⟨0, by simp [hn]⟩

/-- Quantum dimension of the finite object `⊕_{k ∈ s} V_k^{m k}`. -/
def qdimOf (q q' : K) (s : Finset ℕ) (m : ℕ → ℕ) : K :=
  ∑ k ∈ s, (m k : K) * qint q q' (k + 1)

theorem qdimOf_nonneg {q q' : K} (hq : 0 < q) (hqq : q * q' = 1) (s : Finset ℕ) (m : ℕ → ℕ) :
    0 ≤ qdimOf q q' s m := by
  unfold qdimOf
  exact Finset.sum_nonneg fun k _ =>
    mul_nonneg (Nat.cast_nonneg _) (qint_pos hq hqq (Nat.succ_pos k)).le

/-- **Finite type.** The quantum dimension of a finite `U_q(sl₂)` object vanishes at
`q > 0` iff the object is zero. -/
theorem qdimOf_eq_zero_iff {q q' : K} (hq : 0 < q) (hqq : q * q' = 1) (s : Finset ℕ) (m : ℕ → ℕ) :
    qdimOf q q' s m = 0 ↔ ∀ k ∈ s, m k = 0 := by
  constructor
  · intro h k hk
    have hterm := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ =>
      mul_nonneg (Nat.cast_nonneg (m i)) (qint_pos hq hqq (Nat.succ_pos i)).le)).1 h k hk
    rcases mul_eq_zero.1 hterm with h1 | h1
    · exact_mod_cast h1
    · exact absurd h1 (qint_pos hq hqq (Nat.succ_pos k)).ne'
  · intro h
    unfold qdimOf
    exact Finset.sum_eq_zero fun k hk => by simp [h k hk]

/-- **Unknot test in finite type.** If the unknot's transient trace at level `n + 1`,
`dim_q Ω_n`, vanishes, then `Ω_n = 0`: the jet tower is stationary at that level. -/
theorem unknot_transient_zero_forces_stationary {q q' : K} (hq : 0 < q) (hqq : q * q' = 1)
    (s : Finset ℕ) (m : ℕ → ℕ) (htr : qdimOf q q' s m = 0) : ∀ k ∈ s, m k = 0 :=
  (qdimOf_eq_zero_iff hq hqq s m).1 htr

end QOU.MassTheory.MTower.DescendedLevelZeroFiniteType
