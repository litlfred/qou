import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Intervals
import QOU.Nuclear.PauliLadderSymmetry

/-!
# Exact fixed-`N` fermion occupation over a commutative ring

Source: J.-C. Pain, F. Gilleron and Q. Porcherot, *Generating functions for
canonical systems of fermions* (arXiv:1106.0734, library key `pain2011`); see also V. Kashcheyevs,
arXiv:1110.6264 (`kashcheyevs2011`).

Model reading (names only; nothing here is measured). Give each single-particle
level `i` a weight `x i` in a commutative ring `R`. The canonical `N`-fermion
partition function is the elementary symmetric polynomial
`Z N = esymm (x) N`: each `N`-element set of occupied levels contributes the
product of its weights. Two exact facts follow, and neither needs division:

* `occupation_numerator`: the numerator of the occupation of a level `a`,
  `a · Z'_{N-1}` (with `Z'` the partition function of the other levels), is the
  alternating sum `∑_{k=0}^{N-1} (-1)^k a^{k+1} Z_{N-1-k}`. Dividing by `Z N`
  (where it is a unit) gives the usual fixed-`N` occupation; that step is not
  taken here.
* `pain_recursion`: the canonical recursion
  `N · Z_N = (-1)^{N+1} ∑_{j<N} (-1)^j Z_j p_{N-j}`, with `p_m = ∑ x_i^m`,
  is Newton's identity, transported from Mathlib's
  `MvPolynomial.mul_esymm_eq_sum` by evaluation.
* `ladder_le`, `ladderEven_eq`, `ladderOdd_eq` (issue #18419): the Pauli-ladder energy
  `E_d(n)` of `QOU.Nuclear.PauliLadderSymmetry` is `d` times the least level count over every
  placement of `n` fermions on spin-paired equidistant levels. It is the lowest `t`-degree of the
  fixed-`N` partition function with weights `t^level`. So the ladder needs the spacing `d` and
  nothing else: no Fermi energy, no chemical potential. The Fermi energy enters only through the
  separate spacing law `3·A·d_A = 8·ε_F`, which this file does not use.
-/

open Finset Multiset

namespace QOU.Nuclear.FixedNFermionOccupation

variable {R : Type*} [CommRing R]

/-- Adding one level of weight `a`: the `(n+1)`-particle partition function
splits by whether that level is occupied. -/
theorem esymm_cons_succ (a : R) (s : Multiset R) (n : ℕ) :
    (a ::ₘ s).esymm (n + 1) = a * s.esymm n + s.esymm (n + 1) := by
  simp only [Multiset.esymm, Multiset.powersetCard_cons, Multiset.map_add, Multiset.sum_add,
    Multiset.map_map, Function.comp_def, Multiset.prod_cons]
  rw [add_comm, Multiset.sum_map_mul_left]

/-- Occupation numerator of a level of weight `a` in the `(n+1)`-fermion
ensemble, written through the partition functions of the full level set
`a ::ₘ s` only. -/
theorem occupation_numerator (a : R) (s : Multiset R) (n : ℕ) :
    a * s.esymm n =
      ∑ k ∈ range (n + 1), (-1) ^ k * a ^ (k + 1) * (a ::ₘ s).esymm (n - k) := by
  induction n with
  | zero => simp [Multiset.esymm, Multiset.powersetCard_zero_left]
  | succ n ih =>
    rw [Finset.sum_range_succ', Nat.sub_zero, esymm_cons_succ]
    have hs : ∑ k ∈ range (n + 1), (-1 : R) ^ (k + 1) * a ^ (k + 1 + 1) *
        (a ::ₘ s).esymm (n + 1 - (k + 1)) = -a * (a * s.esymm n) := by
      rw [ih, Finset.mul_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [Nat.add_sub_add_right]
      ring
    rw [hs]
    ring

/-- The canonical-ensemble recursion for the fermion partition function
(Newton's identity evaluated at the level weights `f`). -/
theorem pain_recursion {σ : Type*} [Fintype σ] [DecidableEq σ] (f : σ → R) (k : ℕ) :
    (k : R) * (univ.val.map f).esymm k = (-1) ^ (k + 1) *
      ∑ a ∈ antidiagonal k with a.1 < k,
        (-1) ^ a.1 * (univ.val.map f).esymm a.1 * ∑ i, f i ^ a.2 := by
  have h := congrArg (MvPolynomial.aeval (R := ℤ) f) (MvPolynomial.mul_esymm_eq_sum σ ℤ k)
  simpa [MvPolynomial.aeval_esymm_eq_multiset_esymm, MvPolynomial.psum, map_sum,
    map_mul, map_pow] using h

/-- Monotone cost: any `n`-element set of level indices costs at least the first `n`. -/
theorem sum_range_le_sum_of_monotone {f : ℕ → ℕ} (hf : Monotone f) :
    ∀ (n : ℕ) (S : Finset ℕ), S.card = n → ∑ i ∈ range n, f i ≤ ∑ i ∈ S, f i := by
  intro n
  induction n with
  | zero => intro S _; simp
  | succ n ih =>
    intro S hS
    have hne : S.Nonempty := by rw [← Finset.card_pos]; omega
    set m := S.max' hne with hm
    have hmS : m ∈ S := S.max'_mem hne
    have hcard : (S.erase m).card = n := by rw [Finset.card_erase_of_mem hmS]; omega
    have hnm : n ≤ m := by
      by_contra h
      push_neg at h
      have hsub : S ⊆ range m.succ := fun x hx => Finset.mem_range.2 (Nat.lt_succ_of_le (S.le_max' x hx))
      have := card_le_card hsub
      simp at this
      omega
    rw [sum_range_succ, ← add_sum_erase S f hmS, add_comm (f m)]
    exact Nat.add_le_add (ih _ hcard) (hf hnm)

/-- Level count of `n` fermions filling spin-paired equidistant levels from the bottom: the
`i`-th fermion sits on level `i / 2`. -/
def ladder (n : ℕ) : ℕ := ∑ i ∈ range n, i / 2

theorem ladder_even (m : ℕ) : ladder (2 * m) = m * (m - 1) := by
  induction m with
  | zero => simp [ladder]
  | succ m ih =>
    have : 2 * (m + 1) = 2 * m + 1 + 1 := by ring
    rw [ladder, this, sum_range_succ, sum_range_succ, ← ladder, ih]
    have h1 : (2 * m) / 2 = m := by omega
    have h2 : (2 * m + 1) / 2 = m := by omega
    rw [h1, h2]
    cases m with
    | zero => simp
    | succ k => simp only [Nat.add_sub_cancel]; ring

theorem ladder_odd (m : ℕ) : ladder (2 * m + 1) = m ^ 2 := by
  rw [ladder, sum_range_succ, ← ladder, ladder_even]
  have : (2 * m) / 2 = m := by omega
  rw [this]
  cases m with
  | zero => simp
  | succ k => simp only [Nat.add_sub_cancel]; ring

/-- **Ground state with no Fermi level.** Every way of placing `n` fermions on distinct
slots of the spin-paired ladder (slot `i` on level `i / 2`) uses at least `ladder n` level
steps. So the minimum is reached by filling from the bottom, and no Fermi energy enters. -/
theorem ladder_le (n : ℕ) (S : Finset ℕ) (hS : S.card = n) : ladder n ≤ ∑ i ∈ S, i / 2 :=
  sum_range_le_sum_of_monotone (fun _ _ h => Nat.div_le_div_right h) n S hS


/-- The corpus ladder energy `E_d(n)` (`QOU.Nuclear.PauliLadderSymmetry.ladderEven`, `ladderOdd`) is the spacing `d`
times the fixed-`N` ground-state level count. -/
theorem ladderEven_eq (d : R) (m : ℕ) :
    QOU.Nuclear.PauliLadderSymmetry.ladderEven d (m : R) = d * ((ladder (2 * m) : ℕ) : R) := by
  rw [ladder_even, QOU.Nuclear.PauliLadderSymmetry.ladderEven]
  cases m with
  | zero => simp
  | succ k => simp only [Nat.add_sub_cancel]; push_cast; ring

theorem ladderOdd_eq (d : R) (m : ℕ) :
    QOU.Nuclear.PauliLadderSymmetry.ladderOdd d (m : R) = d * ((ladder (2 * m + 1) : ℕ) : R) := by
  rw [ladder_odd, QOU.Nuclear.PauliLadderSymmetry.ladderOdd]; push_cast; ring

end QOU.Nuclear.FixedNFermionOccupation
