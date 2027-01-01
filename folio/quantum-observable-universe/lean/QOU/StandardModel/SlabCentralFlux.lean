import MathlibExt.CentralFluxSum
import QOU.StandardModel.CubicalPlaquetteWords

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Independent central fluxes through the unit squares of a rectangle (S6, `qou-f2xg`)

The lattice is `(ℤ × ℤ) × T`. Choose a flux `k x : ZMod p` for each unit square `x` of the
`Rt × Rx` rectangle. `fluxLinks k` is a function on the edges, the same at every height `t : T`,
with these three properties:

* a plaquette parallel to the rectangle and above the square `x` sees `k x`, and any other plaquette
  sees nothing (`pair_fluxLinks_bd`);
* the boundary of the rectangle sees the total flux `∑ x, k x` (`pair_fluxLinks_loop`).

So the fluxes through different squares can be changed one by one. The price is that a change at `x`
is felt at every height, so the cost grows with the number of heights.
-/

namespace QOU.StandardModel.SlabCentralFlux

open Finset CentralFluxSum
open PeelingAreaBound hiding star
open QOU.StandardModel.CubicalMinimalSurface QOU.StandardModel.CubicalAreaLawVolumeUniform

variable {T D : Type*} [AddCommGroup T] [DecidableEq T] [Fintype D] [LinearOrder D]
variable {p : ℕ} [Fact p.Prime] {Rt Rx : ℕ}

/-- The unit squares of the rectangle. -/
abbrev Square (Rt Rx : ℕ) : Type := {x : ℤ × ℤ // x ∈ rectPts Rt Rx}

theorem card_square (Rt Rx : ℕ) : Fintype.card (Square Rt Rx) = Rt * Rx := by
  rw [Fintype.card_coe, card_rectPts]

/-- The square under a plaquette parallel to the rectangle. -/
def under (Rt Rx : ℕ) : Plaq T D → Option (Square Rt Rx)
  | .par x _ => if h : x ∈ rectPts Rt Rx then some ⟨x, h⟩ else none
  | .mix .. => none
  | .trans .. => none

/-- The function on edges: on an edge in the second direction, the sum of the fluxes of the squares
before it in the first direction. -/
def fluxLinks (k : Square Rt Rx → ZMod p) : Edge T D → ZMod p
  | .pe y _ true => ∑ x : Square Rt Rx, if x.1.2 = y.2 ∧ x.1.1 < y.1 then k x else 0
  | .pe _ _ false => 0
  | .te .. => 0

/-- The pairing as an additive map in the chain. -/
noncomputable def pairHom {E : Type*} (c : E → ZMod p) : (E →₀ ZMod p) →+ ZMod p :=
  AddMonoidHom.mk' (pair c) (pair_add_right c)

/-- **A plaquette sees the flux of the square under it.** -/
theorem pair_fluxLinks_bd (ε : D → T) (k : Square Rt Rx → ZMod p) (q : Plaq T D) :
    pair (fluxLinks k) (bd ε q) = seen k (under Rt Rx q) := by
  have hs (e : Edge T D) : pairHom (fluxLinks k) (Finsupp.single e 1) = fluxLinks k e :=
    (pair_single _ _ _).trans (one_mul _)
  change pairHom (fluxLinks k) (bd ε q) = _
  cases q with
  | mix x t a l => cases a <;> simp [bd, map_add, map_sub, hs, fluxLinks, under, seen]
  | trans x t l m => simp [bd, map_add, map_sub, hs, fluxLinks, under, seen]
  | par x t =>
    simp only [bd, map_add, map_sub, hs, fluxLinks, zero_add, sub_zero]
    rw [← sum_sub_distrib]
    have h1 : ∀ y : Square Rt Rx,
        ((if y.1.2 = (x + u false).2 ∧ y.1.1 < (x + u false).1 then k y else 0) -
          if y.1.2 = x.2 ∧ y.1.1 < x.1 then k y else 0) = if y.1 = x then k y else 0 := by
      intro y
      have e1 : (x + u false).2 = x.2 := by simp [u]
      have e2 : (x + u false).1 = x.1 + 1 := by simp [u]
      rw [e1, e2]
      by_cases h2 : y.1.2 = x.2
      · by_cases h3 : y.1.1 < x.1
        · have h4 : y.1 ≠ x := fun h => by rw [h] at h3; exact lt_irrefl _ h3
          simp [h2, h3, h4, h3.trans (lt_add_one _)]
        · by_cases h4 : y.1.1 = x.1
          · simp [h2, h4, Prod.ext_iff]
          · have h5 : ¬ y.1.1 < x.1 + 1 := by omega
            simp [h3, h4, h5, Prod.ext_iff]
      · simp [h2, Prod.ext_iff]
    rw [sum_congr rfl fun y _ => h1 y]
    by_cases hx : x ∈ rectPts Rt Rx
    · rw [sum_eq_single ⟨x, hx⟩ (fun y _ hy => if_neg fun h => hy (Subtype.ext h)) (by simp)]
      simp [under, hx, seen]
    · rw [sum_eq_zero fun y _ => if_neg fun h : y.1 = x => hx (h ▸ y.2)]
      simp [under, hx, seen]

/-- **The boundary of the rectangle sees the total flux.** -/
theorem pair_fluxLinks_loop (ε : D → T) (k : Square Rt Rx → ZMod p) :
    pair (fluxLinks k) (loop (ZMod p) T D Rt Rx) = ∑ x, k x := by
  have h : loop (ZMod p) T D Rt Rx = ∑ x ∈ rectPts Rt Rx, bd ε (.par x (0 : T)) := loop_eq Rt Rx
  rw [h]
  change pairHom (fluxLinks k) _ = _
  rw [map_sum, ← sum_coe_sort]
  refine sum_congr rfl fun x _ => ?_
  refine (pair_fluxLinks_bd ε k _).trans ?_
  simp [under, seen]

/-- At most `#S` plaquettes of `Λ` lie above a given square, if the plaquettes parallel to the
rectangle sit at heights in `S`. -/
theorem card_above_le {Λ : Finset (Plaq T D)} {S : Finset T}
    (hS : ∀ x t, Plaq.par x t ∈ Λ → t ∈ S) (x : Square Rt Rx) :
    (univ.filter fun q : Λ => under Rt Rx q.1 = some x).card ≤ S.card := by
  rw [← card_map (Function.Embedding.subtype (· ∈ Λ))]
  refine (card_le_card (t := S.image fun t => Plaq.par x.1 t) fun q hq => ?_).trans card_image_le
  obtain ⟨⟨q, hqΛ⟩, hq', rfl⟩ := mem_map.1 hq
  have hu := (mem_filter.1 hq').2
  cases q with
  | par y t =>
    simp only [under] at hu
    split_ifs at hu with h
    have hy : y = x.1 := congrArg Subtype.val (Option.some.inj hu)
    exact mem_image.2 ⟨t, hS y t hqΛ, by rw [← hy]; rfl⟩
  | mix y t a l => simp [under] at hu
  | trans y t l m => simp [under] at hu

end QOU.StandardModel.SlabCentralFlux
