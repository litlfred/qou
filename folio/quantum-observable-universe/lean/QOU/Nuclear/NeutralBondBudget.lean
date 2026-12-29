import QOU.Nuclear.BondPortNeutrality
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# A neutral bond uses at least two ports, so a nucleon has at most three bonds (bean qou-6ldx)

Premise, as in `BondPortNeutrality` (corpus `prop:ckm-web-port-cap-and-mode-sum` item 1): a nucleon is a density node
with `3` outgoing and `3` incoming ports. Here every bond is required to be colour-neutral on its own,
which is the reading of the two-body (edge) term as an isolated two-node web. Bond `j` carries `o j` strands out
and `i j` strands in.

Results, no data and no hypothesis class:

* `two_le_of_neutral` — an occupied neutral bond uses at least two ports at each end.
* `card_occupied_le_three` — so at most three bonds are occupied: the budget `b ≤ 3` of `PortCapBudget`, without the
  `K₄` reading of ⁴He that `bond_uses_one_pair` rests on.
* `ports_eq_two_of_card_three` — a nucleon with three occupied bonds uses every port and puts exactly two strands on
  each, which by `bond_two_strands_are_a_pair` is one each way: one strand pair per bond (P1) and saturation (P2).

Scope: this concerns bonds that are neutral one at a time. Single strands inside an oriented cycle (a face) are not
excluded; they are what the six-port reading W6 counts. Audit: `docs/audits/2026-12-27-neutral-bond-budget.md`.
-/

namespace QOU.Nuclear.NeutralBondBudget

open QOU.Nuclear.BondPortNeutrality
open Finset

/-- An occupied neutral bond carries at least two strands. -/
theorem two_le_of_neutral {o i : ℕ} (hn : Neutral o i) (hpos : 0 < o + i) : 2 ≤ o + i := by
  unfold Neutral at hn; omega

variable {d : ℕ} (o i : Fin d → ℕ)

/-- The occupied bonds. -/
def occupied : Finset (Fin d) := univ.filter (fun j => 0 < o j + i j)

/-- With every bond neutral and `3 + 3` ports, at most three bonds are occupied. -/
theorem card_occupied_le_three (hn : ∀ j, Neutral (o j) (i j))
    (ho : ∑ j, o j ≤ 3) (hi : ∑ j, i j ≤ 3) : (occupied o i).card ≤ 3 := by
  have h2 : 2 * (occupied o i).card ≤ ∑ j ∈ occupied o i, (o j + i j) := by
    have := card_nsmul_le_sum (occupied o i) (fun j => o j + i j) 2
      (fun j hj => two_le_of_neutral (hn j) (mem_filter.mp hj).2)
    simpa [mul_comm] using this
  have hsub : ∑ j ∈ occupied o i, (o j + i j) ≤ ∑ j, (o j + i j) :=
    sum_le_sum_of_subset (subset_univ _)
  have hall : ∑ j, (o j + i j) = ∑ j, o j + ∑ j, i j := sum_add_distrib
  omega

/-- Three occupied bonds use every port, with exactly two strands on each occupied bond. -/
theorem ports_eq_two_of_card_three (hn : ∀ j, Neutral (o j) (i j))
    (ho : ∑ j, o j ≤ 3) (hi : ∑ j, i j ≤ 3) (h3 : (occupied o i).card = 3) :
    (∑ j, o j = 3 ∧ ∑ j, i j = 3) ∧ ∀ j ∈ occupied o i, o j + i j = 2 := by
  have hge : ∀ j ∈ occupied o i, 2 ≤ o j + i j :=
    fun j hj => two_le_of_neutral (hn j) (mem_filter.mp hj).2
  have h2 : 2 * (occupied o i).card ≤ ∑ j ∈ occupied o i, (o j + i j) := by
    have := card_nsmul_le_sum (occupied o i) (fun j => o j + i j) 2 hge
    simpa [mul_comm] using this
  have hsub : ∑ j ∈ occupied o i, (o j + i j) ≤ ∑ j, (o j + i j) :=
    sum_le_sum_of_subset (subset_univ _)
  have hall : ∑ j, (o j + i j) = ∑ j, o j + ∑ j, i j := sum_add_distrib
  refine ⟨by omega, ?_⟩
  intro j hj
  by_contra hne
  have hgt : 2 < o j + i j := lt_of_le_of_ne (hge j hj) (Ne.symm hne)
  have hsplit : (o j + i j) + ∑ k ∈ (occupied o i).erase j, (o k + i k)
      = ∑ k ∈ occupied o i, (o k + i k) := add_sum_erase (occupied o i) (fun k => o k + i k) hj
  have hrest : 2 * ((occupied o i).erase j).card ≤ ∑ k ∈ (occupied o i).erase j, (o k + i k) := by
    have := card_nsmul_le_sum ((occupied o i).erase j) (fun k => o k + i k) 2
      (fun k hk => hge k (mem_of_mem_erase hk))
    simpa [mul_comm] using this
  have hc := card_erase_of_mem hj
  omega

end QOU.Nuclear.NeutralBondBudget
