import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# QOU.Nuclear.QuantumPortPlacement — the port cap under a non-uniform (pivotal) placement

Audit of `conj:three-strand-port-cap` (thread "Critically audit and narrow the conjectures",
2026-12-07). The derivation of the cap (`ThreeStrandPortCapDerivation`) uses three premises:
(P1) at most one strand pair per bond, (P2) saturation, (P3) invariance under *permutations*
of the bonds. (P3) is a classical symmetry: on braided bonds the symmetry is the Hecke algebra,
and its invariant (Markov / pivotal) state weights a placement by `q`-powers of the positions of
its bonds, not uniformly.

This file treats the first case the cap touches: a nucleon of degree `d` that places `d − 1`
pairs, so exactly one bond is left out. Bond `j` is left out with weight `t j > 0` (for the
pivotal state `t j ∝ q^{2j}`). Then

* the total share is still `d − 1` for every weight (`sum_occ`): P1 and P2 alone fix the total,
  so `total_share_le_three` survives the quantum state;
* bond `i` and bond `j` get equal shares exactly when `t i = t j` (`occ_eq_iff`), so under the
  pivotal weights with `q > 1` no two bonds share equally (`pivotal_occ_strictAnti`): the uniform
  per-bond share `3/d` of the cap is the `q = 1` shadow, and `share_eq` holds only at `q = 1`.

At `d = 4` this is the share `1 − q^{2j}/(1 + q² + q⁴ + q⁶)` of bond `j`, against the cap's `3/4`.
-/

namespace QOU.Nuclear.QuantumPortPlacement

open Finset

variable {K : Type*} [CommRing K] {d : ℕ}

/-! Division-free (§7c): `o j` is the share of bond `j` when bond `j` is left out with weight
`t j` and `Z = ∑ t`, i.e. `o j · Z = Z − t j`. -/

/-- **P1 and P2 fix the total.** Whatever the weights, the shares sum to `d − 1`. -/
theorem sum_occ (t o : Fin d → K) (hZ : IsUnit (∑ i, t i))
    (ho : ∀ j, o j * ∑ i, t i = ∑ i, t i - t j) : ∑ j, o j = (d : K) - 1 := by
  apply hZ.mul_right_cancel
  rw [sum_mul, sum_congr rfl fun j _ => ho j, sum_sub_distrib, sum_const, card_univ,
    Fintype.card_fin, nsmul_eq_mul]
  ring

/-- **Equal shares iff equal weights.** -/
theorem occ_eq_iff (t o : Fin d → K) (hZ : IsUnit (∑ i, t i))
    (ho : ∀ j, o j * ∑ i, t i = ∑ i, t i - t j) (i j : Fin d) : o i = o j ↔ t i = t j := by
  constructor
  · intro h
    have := ho i; rw [h, ho j] at this; linear_combination this
  · intro h
    apply hZ.mul_right_cancel
    rw [ho i, ho j, h]

/-- Pivotal exclusion weights `t j = q^{2j}`. -/
def pivotal (q : K) (j : Fin d) : K := q ^ (2 * (j : ℕ))

section Ordered

variable [LinearOrder K] [IsStrictOrderedRing K]

theorem pivotal_sum_pos {q : K} (hq : 0 < q) (hd : 0 < d) : 0 < ∑ i : Fin d, pivotal q i := by
  apply sum_pos (fun i _ => pow_pos hq _)
  exact ⟨⟨0, hd⟩, mem_univ _⟩

/-- **Under the pivotal state with `q > 1` the shares are strictly decreasing in the bond
position**: the uniform cap share fails at every degree `d ≥ 2`. -/
theorem pivotal_occ_strictAnti {q : K} (hq : 1 < q) (hd : 0 < d) (o : Fin d → K)
    (ho : ∀ j, o j * ∑ i : Fin d, pivotal q i = ∑ i : Fin d, pivotal q i - pivotal q j) :
    StrictAnti o := by
  intro i j hij
  have hZ := pivotal_sum_pos (by linarith : (0 : K) < q) hd
  have hp : pivotal q i < pivotal q j := by
    unfold pivotal
    exact pow_lt_pow_right₀ hq (by have : (i : ℕ) < j := hij; omega)
  have : o j * ∑ i : Fin d, pivotal q i < o i * ∑ i : Fin d, pivotal q i := by rw [ho i, ho j]; linarith
  exact lt_of_mul_lt_mul_right this hZ.le

end Ordered

/-- At `q = 1` the pivotal state is uniform and every bond gets `(d − 1)/d`, the cap value:
`o j · d = d − 1`. -/
theorem pivotal_one_occ (o : Fin d → K)
    (ho : ∀ j, o j * ∑ i : Fin d, pivotal (1 : K) i = ∑ i : Fin d, pivotal (1 : K) i - pivotal 1 j) (j : Fin d) :
    o j * d = (d : K) - 1 := by
  have := ho j
  simpa [pivotal, sum_const, card_univ, Fintype.card_fin] using this

/-- **The strand-pair budget fixes the bulk contact share.** With three pairs per nucleon (P1,
`bond_uses_one_pair`) and twelve contacts in the FCC bulk, a bond's bulk share `s` satisfies
`4·s = 1`; the production edge share `s = 1/2` (`2·s = 1`) is the six-port budget of the retired
W6 reading. -/
theorem bulk_share_of_three_pairs {s : K} (h3 : IsUnit (3 : K)) (h : s * 12 = 3) : 4 * s = 1 := by
  have : (3 : K) * (4 * s) = 3 * 1 := by linear_combination h
  exact h3.mul_left_cancel this

theorem half_share_budget {s : K} (h : 2 * s = 1) : s * 12 = 6 := by linear_combination 6 * h

end QOU.Nuclear.QuantumPortPlacement
