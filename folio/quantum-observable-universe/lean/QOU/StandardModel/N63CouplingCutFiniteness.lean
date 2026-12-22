import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Order.Interval.Finset.Defs
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Data.Int.Interval
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

set_option autoImplicit false

/-!
# N63 (power-counting cut) pulled back to a finiteness statement

Degrees are doubled mass dimensions, so they are integers (fermion `3`, scalar `2`,
field strength `4`, derivative `2`, action density `D₂ = 2D = 8`).

* `CouplingGrading`: coupling constants live in a ring `R`, graded by a `ℤ`-indexed family of
  additive subgroups with `1` in degree `0` and multiplicative degrees.
* `support_add_mem`, `zero_mem_support`: over a ring with no zero divisors the degrees that
  carry a nonzero coupling form an additive monoid.
* `cut_tfae`: for an additively closed set `S ∋ 0` of coupling degrees and a set `W` of operator
  degrees with `D ∈ W`, `W + p ⊆ W` (`p > 0`) and `W ⊆ [0, ∞)`, the following are equivalent:
  (1) the cut: every operator degree `w` with a coupling of degree `D - w` has `w ≤ D`;
  (2) only finitely many operator degrees carry a coupling;
  (3) no coupling has negative degree.
* `canonical_weights`: the field weights follow from `D` and the orders of the kinetic terms.
* `tensor_rank_sum`, `koszul_dual_ranks`: the degree-`k` rank of `Vac ⊗ Vac̄` at `n = 2` is
  `C(k+3,3)` (so GK dimension 4), and the dual `Λ_q ⊗ Λ_q` has ranks `1, 4, 6, 4, 1`.

Ring-first: no field, matrix, order on `R`, or real number. No measured value enters.
-/

namespace QOU.StandardModel.N63CouplingCutFiniteness

/-- A `ℤ`-grading of the coupling ring by additive subgroups (degree = doubled mass dimension). -/
structure CouplingGrading (R : Type*) [Ring R] where
  piece : ℤ → AddSubgroup R
  one_mem : (1 : R) ∈ piece 0
  mul_mem : ∀ {i j : ℤ} {a b : R}, a ∈ piece i → b ∈ piece j → a * b ∈ piece (i + j)

variable {R : Type*} [Ring R]

/-- The degrees that carry a nonzero coupling. -/
def CouplingGrading.support (G : CouplingGrading R) : Set ℤ :=
  {i | ∃ a ∈ G.piece i, a ≠ 0}

theorem zero_mem_support [Nontrivial R] (G : CouplingGrading R) : (0 : ℤ) ∈ G.support :=
  ⟨1, G.one_mem, one_ne_zero⟩

/-- In a ring with no zero divisors, nonzero couplings multiply to a nonzero coupling, so the
support is additively closed. -/
theorem support_add_mem [NoZeroDivisors R] (G : CouplingGrading R) {i j : ℤ}
    (hi : i ∈ G.support) (hj : j ∈ G.support) : i + j ∈ G.support := by
  obtain ⟨a, ha, ha0⟩ := hi
  obtain ⟨b, hb, hb0⟩ := hj
  exact ⟨a * b, G.mul_mem ha hb, mul_ne_zero ha0 hb0⟩

/-- Multiples of a support degree stay in the support. -/
theorem nsmul_mem_of_add_closed {S : Set ℤ} (h0 : (0 : ℤ) ∈ S)
    (hadd : ∀ {i j}, i ∈ S → j ∈ S → i + j ∈ S) {e : ℤ} (he : e ∈ S) :
    ∀ n : ℕ, (n : ℤ) * e ∈ S
  | 0 => by simpa using h0
  | n + 1 => by
      have := hadd (nsmul_mem_of_add_closed h0 hadd he n) he
      simpa [add_mul] using this

/-- The operator degrees that carry a coupling in a degree-`D` action density. -/
def coupled (S W : Set ℤ) (D : ℤ) : Set ℤ := {w | w ∈ W ∧ D - w ∈ S}

/-- Closing `W` under `+ p`: multiples of `p` stay in `W`. -/
theorem add_mul_mem {W : Set ℤ} {p D : ℤ} (hD : D ∈ W) (hp : ∀ {w}, w ∈ W → w + p ∈ W) :
    ∀ n : ℕ, D + n * p ∈ W
  | 0 => by simpa using hD
  | n + 1 => by
      have := hp (add_mul_mem hD hp n)
      simpa [add_mul, add_assoc] using this

/-- A negative coupling degree gives an unbounded family of coupled operator degrees. -/
theorem coupled_unbounded {S W : Set ℤ} {D p : ℤ} (h0 : (0 : ℤ) ∈ S)
    (hadd : ∀ {i j}, i ∈ S → j ∈ S → i + j ∈ S) (hD : D ∈ W)
    (hp : ∀ {w}, w ∈ W → w + p ∈ W) (hp0 : 0 < p) {e : ℤ} (he : e ∈ S) (heneg : e < 0) :
    ∀ n : ℕ, D + ((n : ℤ) * (-e)) * p ∈ coupled S W D := by
  intro n
  refine ⟨?_, ?_⟩
  · have := add_mul_mem hD hp (n * (-e).toNat)
    have hcast : ((n * (-e).toNat : ℕ) : ℤ) = (n : ℤ) * (-e) := by
      push_cast; rw [Int.toNat_of_nonneg (by linarith)]
    simpa [hcast] using this
  · have hm := nsmul_mem_of_add_closed h0 hadd he (n * p.toNat)
    have hcast : ((n * p.toNat : ℕ) : ℤ) = (n : ℤ) * p := by
      push_cast; rw [Int.toNat_of_nonneg hp0.le]
    rw [hcast] at hm
    have : D - (D + ((n : ℤ) * (-e)) * p) = (n : ℤ) * p * e := by ring
    rw [this]; exact hm

/-- **The cut is the finiteness of the couplings.** With `S ∋ 0` additively closed (the support
of a coupling ring without zero divisors), `D ∈ W`, `W` closed under `+ p` for some `p > 0` and
`W ⊆ [0, ∞)`, the three statements are equivalent. -/
theorem cut_tfae {S W : Set ℤ} {D p : ℤ} (h0 : (0 : ℤ) ∈ S)
    (hadd : ∀ {i j}, i ∈ S → j ∈ S → i + j ∈ S) (hD : D ∈ W)
    (hp : ∀ {w}, w ∈ W → w + p ∈ W) (hp0 : 0 < p) (hW : ∀ w ∈ W, 0 ≤ w) :
    ((∀ w ∈ coupled S W D, w ≤ D) ↔ (∀ e ∈ S, 0 ≤ e)) ∧
    ((coupled S W D).Finite ↔ (∀ e ∈ S, 0 ≤ e)) := by
  -- (3) ⇒ (1)
  have h31 : (∀ e ∈ S, 0 ≤ e) → ∀ w ∈ coupled S W D, w ≤ D := by
    intro hS w hw; have := hS _ hw.2; linarith
  -- (1) ⇒ (3)
  have h13 : (∀ w ∈ coupled S W D, w ≤ D) → ∀ e ∈ S, 0 ≤ e := by
    intro hcut e he
    by_contra hneg; push_neg at hneg
    have := hcut _ (coupled_unbounded h0 hadd hD hp hp0 he hneg 1)
    have hpos : 0 < ((1 : ℕ) : ℤ) * (-e) * p := by
      have : 0 < -e := by linarith
      simpa using mul_pos this hp0
    linarith
  -- (3) ⇒ (2)
  have h32 : (∀ e ∈ S, 0 ≤ e) → (coupled S W D).Finite := by
    intro hS
    refine (Set.finite_Icc (0 : ℤ) D).subset ?_
    intro w hw; exact ⟨hW w hw.1, h31 hS w hw⟩
  -- (2) ⇒ (3)
  have h23 : (coupled S W D).Finite → ∀ e ∈ S, 0 ≤ e := by
    intro hfin e he
    by_contra hneg; push_neg at hneg
    obtain ⟨B, hB⟩ := Set.Finite.bddAbove hfin
    have hmem := coupled_unbounded h0 hadd hD hp hp0 he hneg ((B - D).toNat + 1)
    have hle := hB hmem
    have h1 : (1 : ℤ) ≤ -e := by linarith
    have h2 : (1 : ℤ) ≤ p := hp0
    set N : ℤ := (((B - D).toNat + 1 : ℕ) : ℤ) with hN
    have h3 : N ≥ B - D + 1 := by
      have := Int.self_le_toNat (B - D); rw [hN]; push_cast; linarith
    have h4 : (0 : ℤ) ≤ N := by positivity
    have h5 : N * (-e) * p ≥ N := by
      have h6 : 1 ≤ (-e) * p := by nlinarith
      nlinarith
    linarith
  exact ⟨⟨h13, h31⟩, ⟨h23, h32⟩⟩

/-- The same statement for the support of a graded coupling ring without zero divisors. -/
theorem cut_tfae_ring [Nontrivial R] [NoZeroDivisors R] (G : CouplingGrading R)
    {W : Set ℤ} {D p : ℤ} (hD : D ∈ W) (hp : ∀ {w}, w ∈ W → w + p ∈ W) (hp0 : 0 < p)
    (hW : ∀ w ∈ W, 0 ≤ w) :
    ((∀ w ∈ coupled G.support W D, w ≤ D) ↔ (∀ e ∈ G.support, 0 ≤ e)) ∧
    ((coupled G.support W D).Finite ↔ (∀ e ∈ G.support, 0 ≤ e)) :=
  cut_tfae (zero_mem_support G) (fun hi hj => support_add_mem G hi hj) hD hp hp0 hW

/-- **Canonical weights from `D` and the kinetic orders** (doubled degrees): first-order Dirac
term `2ψ + 2 = D₂`, second-order scalar term `2φ + 4 = D₂`, Yang–Mills `2F = D₂`, `F = dA`. At
`D₂ = 8` (`D = 4`) this is fermion `3/2`, scalar `1`, field strength `2`, potential `1`. -/
theorem canonical_weights (ψ φ F A : ℤ) (hψ : 2 * ψ + 2 = 8) (hφ : 2 * φ + 4 = 8)
    (hF : 2 * F = 8) (hA : A + 2 = F) : ψ = 3 ∧ φ = 2 ∧ F = 4 ∧ A = 2 := by
  omega

open Finset in
/-- Degree-`k` rank of `Vac ⊗ Vac̄` at `n = 2`: `∑_{i+j=k} (i+1)(j+1) = C(k+3,3)`, written
cleared of the `6`. Cubic growth, so GK dimension `4`. -/
theorem tensor_rank_sum (k : ℕ) :
    6 * ∑ i ∈ range (k + 1), (i + 1) * (k - i + 1) = (k + 1) * (k + 2) * (k + 3) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hs : ∀ i ∈ range (k + 1), (i + 1) * (k + 1 - i + 1) = (i + 1) * (k - i + 1) + (i + 1) := by
      intro i hi
      have : i ≤ k := Nat.lt_succ_iff.mp (mem_range.mp hi)
      rw [show k + 1 - i = k - i + 1 by omega]; ring
    rw [sum_range_succ, sum_congr rfl hs, sum_add_distrib, mul_add, mul_add, ih]
    have hg : ∀ m : ℕ, 2 * ∑ i ∈ range m, (i + 1) = m * (m + 1) := by
      intro m; induction m with
      | zero => simp
      | succ m ihm => rw [sum_range_succ, mul_add, ihm]; ring
    have := hg (k + 1)
    simp only [Nat.sub_self]
    nlinarith [this]

/-- Ranks of the Koszul dual `Λ_q ⊗ Λ_q` (each `Λ_q` has ranks `1, 2, 1`): the convolution is
`1, 4, 6, 4, 1`, with socle in degree `4`. -/
theorem koszul_dual_ranks :
    (List.range 5).map (fun k => ∑ i ∈ Finset.range (k + 1),
      (if i ≤ 2 then Nat.choose 2 i else 0) * (if k - i ≤ 2 then Nat.choose 2 (k - i) else 0))
      = [1, 4, 6, 4, 1] := by
  decide

end QOU.StandardModel.N63CouplingCutFiniteness
