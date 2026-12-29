/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import ToricConicOpt.FusionResonance
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Powerset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.FinCases

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Tait bond cap is the maximal size of a properly 3-edge-coloured graph

`ToricConicOpt.FusionResonance.nTait A = min (A choose 2) (3 * (A / 2))` was introduced as a
definition. This file proves that it is the maximal number of edges of a simple graph on `A`
vertices with a proper colouring of the edges in three colours, for every `A` (`tait_cap`).

A bond set is a finset `E` of two-element vertex sets, coloured by `c : Finset (Fin A) → Fin 3`;
properness says two distinct bonds of the same colour share no vertex.

*Upper bound.* Each colour class is a matching, so it has at most `A / 2` bonds
(`matching_two_mul_card_le`), and there are three colours; independently `E` lies in the
two-element subsets, so `|E| ≤ A choose 2`.

*Attainment.* Induction in steps of four. For `A ≥ 4` one has `nTait (A + 4) = nTait A + 6`, and
six is the number of edges of `K₄`, which is the union of three perfect matchings. So a witness
on `A` vertices beside a separate `K₄` is a witness on `A + 4` vertices
(`ThreeMatchings.beside`). The sizes `0, …, 7` are finite checks.

Reading for the scorecard (identification versus choice, owner 2026-12-13): the identification is
"a bond joins equal-colour ports, one port per colour per nucleon", which is exactly a proper
3-edge-colouring. The remaining choice is saturation, that the ground state attains the bound.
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

/-! ### Witnesses on one to seven vertices

Three explicit matchings `M₀, M₁, M₂` give a bond set `M₀ ∪ M₁ ∪ M₂` coloured by which matching a
bond lies in: no bond at `A = 1`, one at `A = 2`, the triangle at `A = 3`, `K₄` at `A = 4`, `K₄`
with an isolated vertex at `A = 5`, the bipartite graph `aᵢ – b_{i+k}`, `k = 0, 1, 2`, at
`A = 6`, and `K₄` beside a triangle at `A = 7`. -/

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

/-! ### Attainment for every number of vertices -/

/-- Three pairwise disjoint families `M 0, M 1, M 2` of edges on `A` vertices, each of them a
matching: the three colour classes of a properly coloured simple graph. -/
structure ThreeMatchings (A : ℕ) (M : Fin 3 → Finset (Finset (Fin A))) : Prop where
  two : ∀ k, ∀ e ∈ M k, e.card = 2
  matching : ∀ k, ∀ e ∈ M k, ∀ f ∈ M k, e ≠ f → Disjoint e f
  classes : ∀ k l, k ≠ l → Disjoint (M k) (M l)

/-- The union of three disjoint matchings, coloured by the matching an edge lies in, is a
properly coloured graph whose number of edges is the sum of the three sizes. -/
theorem ThreeMatchings.coloured {A : ℕ} {M : Fin 3 → Finset (Finset (Fin A))}
    (h : ThreeMatchings A M) :
    (∀ e ∈ M 0 ∪ M 1 ∪ M 2, e.card = 2) ∧
      ProperThreeColouring (M 0 ∪ M 1 ∪ M 2) (colourOf (M 0) (M 1)) ∧
      (M 0 ∪ M 1 ∪ M 2).card = ∑ k, (M k).card := by
  have hc : ∀ k, ∀ e ∈ M k, colourOf (M 0) (M 1) e = k := by
    intro k e he
    have h0 : k ≠ 0 → e ∉ M 0 := fun hk h' => disjoint_left.1 (h.classes k 0 hk) he h'
    have h1 : k ≠ 1 → e ∉ M 1 := fun hk h' => disjoint_left.1 (h.classes k 1 hk) he h'
    fin_cases k
    · simp only [Fin.zero_eta] at he
      simp [colourOf, he]
    · simp only [Fin.mk_one] at he
      simp [colourOf, he, h0 (by decide)]
    · simp [colourOf, h0 (by decide), h1 (by decide)]
  have hm : ∀ e ∈ M 0 ∪ M 1 ∪ M 2, e ∈ M (colourOf (M 0) (M 1) e) := by
    intro e he
    simp only [mem_union] at he
    rcases he with (he | he) | he <;> rw [hc _ e he] <;> exact he
  refine ⟨fun e he => h.two _ e (hm e he), fun e he f hf hne hcol => ?_, ?_⟩
  · exact h.matching _ e (hm e he) f (hcol ▸ hm f hf) hne
  · rw [card_union_of_disjoint, card_union_of_disjoint (h.classes 0 1 (by decide)),
      Fin.sum_univ_three]
    exact disjoint_union_left.2 ⟨h.classes 0 2 (by decide), h.classes 1 2 (by decide)⟩

/-- Two graphs side by side: `M` on the first `A` vertices and `N` on the last `B`. -/
def beside {A B : ℕ} (M : Fin 3 → Finset (Finset (Fin A))) (N : Fin 3 → Finset (Finset (Fin B)))
    (k : Fin 3) : Finset (Finset (Fin (A + B))) :=
  (M k).map (mapEmbedding (Fin.castAddEmb B)).toEmbedding ∪
    (N k).map (mapEmbedding (Fin.natAddEmb A)).toEmbedding

theorem disjoint_left_right {A B : ℕ} (e : Finset (Fin A)) (f : Finset (Fin B)) :
    Disjoint (e.map (Fin.castAddEmb B)) (f.map (Fin.natAddEmb A)) := by
  rw [disjoint_left]
  intro x hx hy
  obtain ⟨i, -, rfl⟩ := mem_map.1 hx
  obtain ⟨j, -, hj⟩ := mem_map.1 hy
  have := congrArg Fin.val hj
  simp only [Fin.natAddEmb_apply, Fin.castAddEmb_apply, Fin.coe_natAdd, Fin.coe_castAdd] at this
  omega

theorem mem_beside {A B : ℕ} {M : Fin 3 → Finset (Finset (Fin A))}
    {N : Fin 3 → Finset (Finset (Fin B))} {k : Fin 3} {x : Finset (Fin (A + B))} :
    x ∈ beside M N k ↔ (∃ e ∈ M k, e.map (Fin.castAddEmb B) = x) ∨
      ∃ f ∈ N k, f.map (Fin.natAddEmb A) = x := by
  simp only [beside, mem_union, mem_map]
  rfl

/-- Three matchings beside three matchings are three matchings, and the sizes add. -/
theorem ThreeMatchings.beside {A B : ℕ} {M : Fin 3 → Finset (Finset (Fin A))}
    {N : Fin 3 → Finset (Finset (Fin B))} (hM : ThreeMatchings A M) (hN : ThreeMatchings B N) :
    ThreeMatchings (A + B) (beside M N) ∧
      ∑ k, (TaitCapBound.beside M N k).card = ∑ k, (M k).card + ∑ k, (N k).card := by
  have hne : ∀ k, ∀ e ∈ M k, ∀ f : Finset (Fin B),
      e.map (Fin.castAddEmb B) ≠ f.map (Fin.natAddEmb A) := by
    intro k e he f heq
    have hd := disjoint_left_right e f
    rw [← heq, disjoint_self_iff_empty, map_eq_empty] at hd
    have := hM.two k e he
    simp [hd] at this
  refine ⟨⟨?_, ?_, ?_⟩, ?_⟩
  · intro k x hx
    rcases mem_beside.1 hx with ⟨e, he, rfl⟩ | ⟨f, hf, rfl⟩
    · rw [card_map, hM.two k e he]
    · rw [card_map, hN.two k f hf]
  · intro k x hx y hy hxy
    rcases mem_beside.1 hx with ⟨e, he, rfl⟩ | ⟨e, he, rfl⟩ <;>
      rcases mem_beside.1 hy with ⟨f, hf, rfl⟩ | ⟨f, hf, rfl⟩
    · exact (disjoint_map _).2 (hM.matching k e he f hf fun h => hxy (by rw [h]))
    · exact disjoint_left_right e f
    · exact (disjoint_left_right f e).symm
    · exact (disjoint_map _).2 (hN.matching k e he f hf fun h => hxy (by rw [h]))
  · intro k l hkl
    rw [disjoint_left]
    intro x hx hy
    rcases mem_beside.1 hx with ⟨e, he, rfl⟩ | ⟨e, he, rfl⟩ <;>
      rcases mem_beside.1 hy with ⟨f, hf, h⟩ | ⟨f, hf, h⟩
    · rw [map_inj] at h
      exact disjoint_left.1 (hM.classes k l hkl) he (h ▸ hf)
    · exact hne k e he f h.symm
    · exact hne l f hf e h
    · rw [map_inj] at h
      exact disjoint_left.1 (hN.classes k l hkl) he (h ▸ hf)
  · rw [← sum_add_distrib]
    refine sum_congr rfl fun k _ => ?_
    rw [TaitCapBound.beside, card_union_of_disjoint, card_map, card_map]
    rw [disjoint_left]
    intro x hx hy
    obtain ⟨e, he, rfl⟩ := mem_map.1 hx
    obtain ⟨f, -, h⟩ := mem_map.1 hy
    exact hne k e he f h.symm

/-- `K₄` as three perfect matchings. -/
def k4Classes : Fin 3 → Finset (Finset (Fin 4)) := ![k4M₀, k4M₁, k4M₂]

theorem k4Classes_threeMatchings : ThreeMatchings 4 k4Classes :=
  ⟨by decide, by decide, by decide⟩

/-- Four more vertices raise the cap by the six edges of `K₄`. -/
theorem nTait_add_four {A : ℕ} (hA : 4 ≤ A) :
    FusionResonance.nTait (A + 4) = FusionResonance.nTait A + 6 := by
  have key : ∀ n : ℕ, 4 ≤ n → FusionResonance.nTait n = 3 * (n / 2) := by
    intro n hn
    refine min_eq_right ((Nat.le_div_iff_mul_le (by norm_num)).2 ?_)
    have h1 : 3 * (n / 2) * 2 ≤ 3 * n := by omega
    exact h1.trans (by rw [mul_comm]; exact Nat.mul_le_mul_left n (by omega))
  rw [key _ hA, key _ (by omega)]
  omega

/-- For every `A` there are three disjoint matchings on `A` vertices with `nTait A` edges. -/
theorem exists_threeMatchings : ∀ A : ℕ, ∃ M : Fin 3 → Finset (Finset (Fin A)),
    ThreeMatchings A M ∧ ∑ k, (M k).card = FusionResonance.nTait A
  | 0 => ⟨fun _ => ∅, ⟨by decide, by decide, by decide⟩, by decide⟩
  | 1 => ⟨fun _ => ∅, ⟨by decide, by decide, by decide⟩, by decide⟩
  | 2 => ⟨![two, ∅, ∅], ⟨by decide, by decide, by decide⟩, by decide⟩
  | 3 => ⟨![triM₀, triM₁, triM₂], ⟨by decide, by decide, by decide⟩, by decide⟩
  | 4 => ⟨k4Classes, k4Classes_threeMatchings, by decide⟩
  | 5 => ⟨![k4p1M₀, k4p1M₁, k4p1M₂], ⟨by decide, by decide, by decide⟩, by decide⟩
  | 6 => ⟨![circ6M0, circ6M1, circ6M2],
      ⟨by decide +kernel, by decide +kernel, by decide +kernel⟩, by decide +kernel⟩
  | 7 => ⟨![k4triM₀, k4triM₁, k4triM₂],
      ⟨by decide +kernel, by decide +kernel, by decide +kernel⟩, by decide +kernel⟩
  | A + 8 => by
      obtain ⟨M, hM, hs⟩ := exists_threeMatchings (A + 4)
      obtain ⟨h, hc⟩ := hM.beside k4Classes_threeMatchings
      refine ⟨_, h, ?_⟩
      rw [hc, hs, show A + 8 = A + 4 + 4 from rfl, nTait_add_four (A := A + 4) (by omega)]
      rfl

/-- **The Tait bond cap is the exact maximum.** For every `A`: in a properly 3-edge-coloured
simple graph on `A` vertices each colour class has at most `A / 2` edges, so there are at most
`3 * (A / 2)` edges, and there are at most `A choose 2`; hence at most `nTait A`. Some properly
3-edge-coloured simple graph on `A` vertices has exactly `nTait A` edges. -/
theorem tait_cap (A : ℕ) :
    (∀ (E : Finset (Finset (Fin A))) (c : Finset (Fin A) → Fin 3), (∀ e ∈ E, e.card = 2) →
      ProperThreeColouring E c →
        (∀ k, (E.filter fun e => c e = k).card ≤ A / 2) ∧ E.card ≤ 3 * (A / 2) ∧
          E.card ≤ A.choose 2 ∧ E.card ≤ FusionResonance.nTait A) ∧
    ∃ (E : Finset (Finset (Fin A))) (c : Finset (Fin A) → Fin 3), (∀ e ∈ E, e.card = 2) ∧
      ProperThreeColouring E c ∧ E.card = FusionResonance.nTait A := by
  refine ⟨fun E c h2 hc => ⟨fun k => ?_, card_le_three_mul_half E h2 c hc,
    card_le_choose_two E h2, card_le_nTait E h2 c hc⟩, ?_⟩
  · refine matching_card_le _ (fun e he => h2 e (mem_filter.1 he).1) fun e he f hf hne => ?_
    exact hc e (mem_filter.1 he).1 f (mem_filter.1 hf).1 hne
      ((mem_filter.1 he).2.trans (mem_filter.1 hf).2.symm)
  · obtain ⟨M, hM, hs⟩ := exists_threeMatchings A
    obtain ⟨h2, hp, hcard⟩ := hM.coloured
    exact ⟨_, _, h2, hp, hcard.trans hs⟩

end ToricConicOpt.TaitCapBound
