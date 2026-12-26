/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import ToricConicOpt.FusionResonance
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Powerset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Tait bond cap is the maximal size of a properly 3-edge-coloured graph

`ToricConicOpt.FusionResonance.nTait A = min (A choose 2) (3 * (A / 2))` was introduced as a
definition. This file proves the upper half of what it is meant to be: any simple graph on `A`
vertices whose edges carry a proper colouring with three colours has at most `nTait A` edges.

A bond set is a finset `E` of two-element vertex sets, coloured by `c : Finset (Fin A) → Fin 3`;
properness says two distinct bonds of the same colour share no vertex. Each colour class is then
a matching, so it has at most `A / 2` bonds (`matching_two_mul_card_le`), and there are three
colours; independently `E` lies in the two-element subsets, so `|E| ≤ A choose 2`.

Reading for the scorecard (identification versus choice, owner 2026-12-13): the identification is
"a bond joins equal-colour ports, one port per colour per nucleon", which is exactly a proper
3-edge-colouring. The remaining choice is saturation, that the ground state attains the bound.
Attainment at the sizes used by the fusion table is `nTait_attained_four` and friends.
-/

set_option autoImplicit false

namespace ToricConicOpt.TaitCapBound

open Finset

/-- A family of pairwise disjoint two-element subsets of `Fin A` has at most `A / 2` members. -/
theorem matching_two_mul_card_le {A : ℕ} (M : Finset (Finset (Fin A)))
    (h2 : ∀ e ∈ M, e.card = 2)
    (hdisj : ∀ e ∈ M, ∀ f ∈ M, e ≠ f → Disjoint e f) : 2 * M.card ≤ A := by
  have hpd : (M : Set (Finset (Fin A))).PairwiseDisjoint id := by
    intro e he f hf hne
    exact hdisj e he f hf hne
  have hcard : (M.biUnion id).card = ∑ e ∈ M, (id e).card := card_biUnion hpd
  have hsum : ∑ e ∈ M, (id e).card = M.card * 2 := by
    rw [sum_congr rfl (fun e he => (h2 e he : (id e).card = 2)), sum_const, smul_eq_mul]
  have hle : (M.biUnion id).card ≤ A := by
    simpa using card_le_univ (M.biUnion id)
  omega

/-- A matching has at most `A / 2` members. -/
theorem matching_card_le {A : ℕ} (M : Finset (Finset (Fin A)))
    (h2 : ∀ e ∈ M, e.card = 2)
    (hdisj : ∀ e ∈ M, ∀ f ∈ M, e ≠ f → Disjoint e f) : M.card ≤ A / 2 := by
  have := matching_two_mul_card_le M h2 hdisj
  omega

/-- Proper three-edge-colouring of a bond set: distinct bonds of equal colour are disjoint. -/
def ProperThreeColouring {A : ℕ} (E : Finset (Finset (Fin A))) (c : Finset (Fin A) → Fin 3) :
    Prop :=
  ∀ e ∈ E, ∀ f ∈ E, e ≠ f → c e = c f → Disjoint e f

/-- **Colour bound.** A properly three-edge-coloured bond set has at most `3 * (A / 2)` bonds. -/
theorem card_le_three_mul_half {A : ℕ} (E : Finset (Finset (Fin A)))
    (h2 : ∀ e ∈ E, e.card = 2) (c : Finset (Fin A) → Fin 3)
    (hc : ProperThreeColouring E c) : E.card ≤ 3 * (A / 2) := by
  have hsplit : E.card = ∑ k : Fin 3, (E.filter (fun e => c e = k)).card :=
    card_eq_sum_card_fiberwise (fun e _ => mem_univ (c e))
  have hk : ∀ k : Fin 3, (E.filter (fun e => c e = k)).card ≤ A / 2 := by
    intro k
    apply matching_card_le
    · intro e he; exact h2 e (mem_filter.1 he).1
    · intro e he f hf hne
      have he' := mem_filter.1 he
      have hf' := mem_filter.1 hf
      exact hc e he'.1 f hf'.1 hne (he'.2.trans hf'.2.symm)
  rw [hsplit]
  calc ∑ k : Fin 3, (E.filter (fun e => c e = k)).card
      ≤ ∑ _k : Fin 3, A / 2 := Finset.sum_le_sum (fun k _ => hk k)
    _ = 3 * (A / 2) := by simp

/-- **Pair bound.** A set of two-element subsets of `Fin A` has at most `A choose 2` members. -/
theorem card_le_choose_two {A : ℕ} (E : Finset (Finset (Fin A)))
    (h2 : ∀ e ∈ E, e.card = 2) : E.card ≤ A.choose 2 := by
  have hsub : E ⊆ powersetCard 2 (univ : Finset (Fin A)) := by
    intro e he
    exact mem_powersetCard.2 ⟨subset_univ e, h2 e he⟩
  simpa [card_powersetCard] using card_le_card hsub

/-- **The Tait cap is an upper bound.** Every properly three-edge-coloured bond set on `A`
vertices has at most `nTait A` bonds. -/
theorem card_le_nTait {A : ℕ} (E : Finset (Finset (Fin A)))
    (h2 : ∀ e ∈ E, e.card = 2) (c : Finset (Fin A) → Fin 3)
    (hc : ProperThreeColouring E c) : E.card ≤ FusionResonance.nTait A := by
  rw [FusionResonance.nTait_eq_choose]
  exact le_min (card_le_choose_two E h2) (card_le_three_mul_half E h2 c hc)

/-! ### Attainment at the sizes used by the fusion table

Three explicit matchings `M₀, M₁, M₂` give a bond set `M₀ ∪ M₁ ∪ M₂` coloured by which matching a
bond lies in. `K₄` attains the cap at `A = 4`; the bipartite circulant `aᵢ – b_{i+k}`, `k = 0, 1, 2`,
attains it at `A = 6, 8, 10, 12`; an isolated vertex added to `K₄` attains it at `A = 5`, and to the
circulants at `A = 9, 11`. Small cases: no bond at `A = 1`, one at `A = 2`, the triangle at `A = 3`,
and `K₄` beside a triangle at `A = 7`. So the cap is attained for every `A ≤ 12`. -/

/-- Colour of a bond: the index of the first of three matchings containing it. -/
def colourOf {A : ℕ} (M₀ M₁ : Finset (Finset (Fin A))) (e : Finset (Fin A)) : Fin 3 :=
  if e ∈ M₀ then 0 else if e ∈ M₁ then 1 else 2

/-- `K₄` as three perfect matchings. -/
def k4M₀ : Finset (Finset (Fin 4)) := {{0, 1}, {2, 3}}
def k4M₁ : Finset (Finset (Fin 4)) := {{0, 2}, {1, 3}}
def k4M₂ : Finset (Finset (Fin 4)) := {{0, 3}, {1, 2}}
def k4 : Finset (Finset (Fin 4)) := k4M₀ ∪ k4M₁ ∪ k4M₂

theorem nTait_attained_four :
    (∀ e ∈ k4, e.card = 2) ∧ ProperThreeColouring k4 (colourOf k4M₀ k4M₁) ∧
      k4.card = FusionResonance.nTait 4 := by
  refine ⟨by decide, by unfold ProperThreeColouring; decide, by decide⟩

/-- `K₄` plus an isolated vertex, on five vertices. -/
def k4p1M₀ : Finset (Finset (Fin 5)) := {{0, 1}, {2, 3}}
def k4p1M₁ : Finset (Finset (Fin 5)) := {{0, 2}, {1, 3}}
def k4p1M₂ : Finset (Finset (Fin 5)) := {{0, 3}, {1, 2}}
def k4p1 : Finset (Finset (Fin 5)) := k4p1M₀ ∪ k4p1M₁ ∪ k4p1M₂

theorem nTait_attained_five :
    (∀ e ∈ k4p1, e.card = 2) ∧ ProperThreeColouring k4p1 (colourOf k4p1M₀ k4p1M₁) ∧
      k4p1.card = FusionResonance.nTait 5 := by
  refine ⟨by decide, by unfold ProperThreeColouring; decide, by decide⟩

def circ6M0 : Finset (Finset (Fin 6)) := {{0, 3}, {1, 4}, {2, 5}}
def circ6M1 : Finset (Finset (Fin 6)) := {{0, 4}, {1, 5}, {2, 3}}
def circ6M2 : Finset (Finset (Fin 6)) := {{0, 5}, {1, 3}, {2, 4}}
def circ6 : Finset (Finset (Fin 6)) := circ6M0 ∪ circ6M1 ∪ circ6M2

/-- The bipartite circulant `aᵢ – b_(i+k mod 3)`, `k = 0, 1, 2`, attains the cap at `A = 6`. -/
theorem nTait_attained_six :
    (∀ e ∈ circ6, e.card = 2) ∧ ProperThreeColouring circ6 (colourOf circ6M0 circ6M1) ∧
      circ6.card = FusionResonance.nTait 6 := by
  refine ⟨by decide +kernel, by unfold ProperThreeColouring; decide +kernel, by decide +kernel⟩

def circ8M0 : Finset (Finset (Fin 8)) := {{0, 4}, {1, 5}, {2, 6}, {3, 7}}
def circ8M1 : Finset (Finset (Fin 8)) := {{0, 5}, {1, 6}, {2, 7}, {3, 4}}
def circ8M2 : Finset (Finset (Fin 8)) := {{0, 6}, {1, 7}, {2, 4}, {3, 5}}
def circ8 : Finset (Finset (Fin 8)) := circ8M0 ∪ circ8M1 ∪ circ8M2

/-- The bipartite circulant `aᵢ – b_(i+k mod 4)`, `k = 0, 1, 2`, attains the cap at `A = 8`. -/
theorem nTait_attained_eight :
    (∀ e ∈ circ8, e.card = 2) ∧ ProperThreeColouring circ8 (colourOf circ8M0 circ8M1) ∧
      circ8.card = FusionResonance.nTait 8 := by
  refine ⟨by decide +kernel, by unfold ProperThreeColouring; decide +kernel, by decide +kernel⟩

def circ12M0 : Finset (Finset (Fin 12)) := {{0, 6}, {1, 7}, {2, 8}, {3, 9}, {4, 10}, {5, 11}}
def circ12M1 : Finset (Finset (Fin 12)) := {{0, 7}, {1, 8}, {2, 9}, {3, 10}, {4, 11}, {5, 6}}
def circ12M2 : Finset (Finset (Fin 12)) := {{0, 8}, {1, 9}, {2, 10}, {3, 11}, {4, 6}, {5, 7}}
def circ12 : Finset (Finset (Fin 12)) := circ12M0 ∪ circ12M1 ∪ circ12M2

set_option maxHeartbeats 2000000 in
set_option maxRecDepth 100000 in
/-- The bipartite circulant `aᵢ – b_(i+k mod 6)`, `k = 0, 1, 2`, attains the cap at `A = 12`. -/
theorem nTait_attained_twelve :
    (∀ e ∈ circ12, e.card = 2) ∧ ProperThreeColouring circ12 (colourOf circ12M0 circ12M1) ∧
      circ12.card = FusionResonance.nTait 12 := by
  refine ⟨by decide +kernel, by unfold ProperThreeColouring; decide +kernel, by decide +kernel⟩

/-- No bond on one vertex: the cap `0` at `A = 1`. -/
def one : Finset (Finset (Fin 1)) := ∅

theorem nTait_attained_one :
    (∀ e ∈ one, e.card = 2) ∧ ProperThreeColouring one (colourOf ∅ ∅) ∧
      one.card = FusionResonance.nTait 1 := by
  refine ⟨by decide, by unfold ProperThreeColouring; decide, by decide⟩

/-- One bond: the cap `1` at `A = 2`. -/
def two : Finset (Finset (Fin 2)) := {{0, 1}}

theorem nTait_attained_two :
    (∀ e ∈ two, e.card = 2) ∧ ProperThreeColouring two (colourOf two ∅) ∧
      two.card = FusionResonance.nTait 2 := by
  refine ⟨by decide, by unfold ProperThreeColouring; decide, by decide⟩

/-- The triangle, one colour per bond: the cap `3` at `A = 3`. -/
def triM₀ : Finset (Finset (Fin 3)) := {{0, 1}}
def triM₁ : Finset (Finset (Fin 3)) := {{1, 2}}
def triM₂ : Finset (Finset (Fin 3)) := {{0, 2}}
def tri : Finset (Finset (Fin 3)) := triM₀ ∪ triM₁ ∪ triM₂

theorem nTait_attained_three :
    (∀ e ∈ tri, e.card = 2) ∧ ProperThreeColouring tri (colourOf triM₀ triM₁) ∧
      tri.card = FusionResonance.nTait 3 := by
  refine ⟨by decide, by unfold ProperThreeColouring; decide, by decide⟩

/-- `K₄` on `0,1,2,3` beside a triangle on `4,5,6`: the cap `9` at `A = 7`. -/
def k4triM₀ : Finset (Finset (Fin 7)) := {{0, 1}, {2, 3}, {4, 5}}
def k4triM₁ : Finset (Finset (Fin 7)) := {{0, 2}, {1, 3}, {5, 6}}
def k4triM₂ : Finset (Finset (Fin 7)) := {{0, 3}, {1, 2}, {4, 6}}
def k4tri : Finset (Finset (Fin 7)) := k4triM₀ ∪ k4triM₁ ∪ k4triM₂

theorem nTait_attained_seven :
    (∀ e ∈ k4tri, e.card = 2) ∧ ProperThreeColouring k4tri (colourOf k4triM₀ k4triM₁) ∧
      k4tri.card = FusionResonance.nTait 7 := by
  refine ⟨by decide +kernel, by unfold ProperThreeColouring; decide +kernel, by decide +kernel⟩

/-- The circulant on `0..7` with the isolated vertex `8`: the cap `12` at `A = 9`. -/
def circ8p1M0 : Finset (Finset (Fin 9)) := {{0, 4}, {1, 5}, {2, 6}, {3, 7}}
def circ8p1M1 : Finset (Finset (Fin 9)) := {{0, 5}, {1, 6}, {2, 7}, {3, 4}}
def circ8p1M2 : Finset (Finset (Fin 9)) := {{0, 6}, {1, 7}, {2, 4}, {3, 5}}
def circ8p1 : Finset (Finset (Fin 9)) := circ8p1M0 ∪ circ8p1M1 ∪ circ8p1M2

set_option maxHeartbeats 2000000 in
theorem nTait_attained_nine :
    (∀ e ∈ circ8p1, e.card = 2) ∧ ProperThreeColouring circ8p1 (colourOf circ8p1M0 circ8p1M1) ∧
      circ8p1.card = FusionResonance.nTait 9 := by
  refine ⟨by decide +kernel, by unfold ProperThreeColouring; decide +kernel, by decide +kernel⟩

/-- The bipartite circulant `aᵢ – b_(i+k mod 5)`, `k = 0, 1, 2`: the cap `15` at `A = 10`. -/
def circ10M0 : Finset (Finset (Fin 10)) := {{0, 5}, {1, 6}, {2, 7}, {3, 8}, {4, 9}}
def circ10M1 : Finset (Finset (Fin 10)) := {{0, 6}, {1, 7}, {2, 8}, {3, 9}, {4, 5}}
def circ10M2 : Finset (Finset (Fin 10)) := {{0, 7}, {1, 8}, {2, 9}, {3, 5}, {4, 6}}
def circ10 : Finset (Finset (Fin 10)) := circ10M0 ∪ circ10M1 ∪ circ10M2

set_option maxHeartbeats 2000000 in
theorem nTait_attained_ten :
    (∀ e ∈ circ10, e.card = 2) ∧ ProperThreeColouring circ10 (colourOf circ10M0 circ10M1) ∧
      circ10.card = FusionResonance.nTait 10 := by
  refine ⟨by decide +kernel, by unfold ProperThreeColouring; decide +kernel, by decide +kernel⟩

/-- The same circulant with the isolated vertex `10`: the cap `15` at `A = 11`. -/
def circ10p1M0 : Finset (Finset (Fin 11)) := {{0, 5}, {1, 6}, {2, 7}, {3, 8}, {4, 9}}
def circ10p1M1 : Finset (Finset (Fin 11)) := {{0, 6}, {1, 7}, {2, 8}, {3, 9}, {4, 5}}
def circ10p1M2 : Finset (Finset (Fin 11)) := {{0, 7}, {1, 8}, {2, 9}, {3, 5}, {4, 6}}
def circ10p1 : Finset (Finset (Fin 11)) := circ10p1M0 ∪ circ10p1M1 ∪ circ10p1M2

set_option maxHeartbeats 2000000 in
theorem nTait_attained_eleven :
    (∀ e ∈ circ10p1, e.card = 2) ∧ ProperThreeColouring circ10p1 (colourOf circ10p1M0 circ10p1M1) ∧
      circ10p1.card = FusionResonance.nTait 11 := by
  refine ⟨by decide +kernel, by unfold ProperThreeColouring; decide +kernel, by decide +kernel⟩

end ToricConicOpt.TaitCapBound
