import QOU.BringsSurface.S5EuclideanSignatures
import Mathlib.Data.ZMod.QuotientGroup
import Mathlib.GroupTheory.Index

/-!
# `QOU.BringsSurface.S5RegularMapTorus` — no regular `S₅`-map on the torus

Thread "Close the Bring surface gaps" (2026-12-03), bean `qou-gu23`, parent `qou-qhcr`.
Owner ruling 2026-12-03 (card, 22:33Z): prove the branched-cover existence step for surfaces built
from maps (the map-first setting of 2026-11-27).

## Scope: the single-dart-orbit case

A map on which `G` acts freely and transitively on darts is a *regular map*. In the standard coset
model (Jones–Singerman) its darts are the elements of `G`, the vertex rotation is right
multiplication by `a`, the edge involution is right multiplication by an involution `b ≠ 1`, and
the faces come from `a * b`. Vertices, edges and faces are the left cosets of `⟨a⟩`, `⟨b⟩` and
`⟨a * b⟩`, so their numbers are the indices of these cyclic subgroups, and `⟨a, b⟩ = G` says the
map is connected.

In this model the monodromy step needs no topology: `(b, a, (b a)⁻¹)` is already a generating
vector of the quotient signature `(0; 2, ord a, ord (a b))`. So the generating vector is read off
the map rather than supplied by Riemann's existence theorem.

* `regular_map_euler_zero_cases`: Euler characteristic `0` forces
  `(ord a, ord (a b)) ∈ {(3, 6), (4, 4), (6, 3)}` when `|G| = 120`.
* `no_S5_regular_map_on_torus`: no regular map with dart group `S₅` has Euler characteristic `0`.
  The proof is the Euclidean exclusions of `S5EuclideanSignatures`.

## What stays open

Maps with several dart orbits (an `S₅`-map that is not regular). There the quotient map has more
than one dart and the product-one relation of the generating vector comes from the planarity of the
quotient, which is not formalised here. Bean `qou-gu23` stays open.

No `sorry`, no axiom, no `native_decide`.

Ref: [farkas-kra1992] §V.1.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.S5RegularMapTorus

open Equiv Subgroup QOU.BringsSurface.S5EuclideanSignatures

/-- Number of vertices of the regular map with rotation `a`: the cosets of `⟨a⟩`. -/
noncomputable def vertices {G : Type*} [Group G] (a : G) : ℕ := (zpowers a).index

/-- Number of edges of the regular map with edge involution `b`: the cosets of `⟨b⟩`. -/
noncomputable def edges {G : Type*} [Group G] (b : G) : ℕ := (zpowers b).index

/-- Number of faces of the regular map: the cosets of `⟨a * b⟩`. -/
noncomputable def faces {G : Type*} [Group G] (a b : G) : ℕ := (zpowers (a * b)).index

theorem index_zpowers_mul {G : Type*} [Group G] [Finite G] (a : G) :
    (zpowers a).index * orderOf a = Nat.card G := by
  rw [← Nat.card_zpowers]; exact index_mul_card _

theorem card_perm_five : Nat.card (Perm (Fin 5)) = 120 := by
  rw [Nat.card_eq_fintype_card, Fintype.card_perm, Fintype.card_fin]; rfl

/-- Arithmetic core: `V + F = E` with `V·p = F·r = 120` and `E = 60`. -/
theorem euler_zero_cases (V F p r : ℕ) (hV : V * p = 120) (hF : F * r = 120)
    (hE : V + F = 60) : (p = 3 ∧ r = 6) ∨ (p = 4 ∧ r = 4) ∨ (p = 6 ∧ r = 3) := by
  have hVle : V ≤ 60 := by omega
  have hp : p = 120 / V := by
    have : 0 < V := by rcases Nat.eq_zero_or_pos V with h | h <;> [simp [h] at hV; exact h]
    rw [← hV, Nat.mul_div_cancel_left _ this]
  have hr : r = 120 / F := by
    have : 0 < F := by rcases Nat.eq_zero_or_pos F with h | h <;> [simp [h] at hF; exact h]
    rw [← hF, Nat.mul_div_cancel_left _ this]
  have hF' : F = 60 - V := by omega
  subst hF' hp hr
  interval_cases V <;> simp_all

/-- In `S₅`, a regular map with Euler characteristic `0` has `(ord a, ord (a b))` equal to
`(3, 6)`, `(4, 4)` or `(6, 3)`. -/
theorem regular_map_euler_zero_cases (a b : Perm (Fin 5)) (hb : b * b = 1) (hb1 : b ≠ 1)
    (hχ : vertices a + faces a b = edges b) :
    (orderOf a = 3 ∧ orderOf (a * b) = 6) ∨ (orderOf a = 4 ∧ orderOf (a * b) = 4) ∨
      (orderOf a = 6 ∧ orderOf (a * b) = 3) := by
  have hob : orderOf b = 2 := orderOf_eq_prime (by rw [pow_two]; exact hb) hb1
  have hE : edges b = 60 := by
    have := index_zpowers_mul b
    rw [hob, card_perm_five] at this
    unfold edges; omega
  have hV := index_zpowers_mul a
  have hF := index_zpowers_mul (a * b)
  rw [card_perm_five] at hV hF
  exact euler_zero_cases _ _ _ _ hV hF (by unfold vertices faces at hχ; omega)

theorem orderOf_ba (a b : Perm (Fin 5)) (hb : b * b = 1) : orderOf (b * a) = orderOf (a * b) := by
  have hbinv : b⁻¹ = b := inv_eq_of_mul_eq_one_right hb
  have : b * a = b * (a * b) * b⁻¹ := by rw [hbinv, mul_assoc, mul_assoc, hb, mul_one]
  have h := MulEquiv.orderOf_eq (MulAut.conj b) (a * b)
  rw [MulAut.conj_apply] at h
  rw [this, h]

/-- **No regular map with dart group `S₅` lies on the torus.** Here `a` is the vertex rotation,
`b ≠ 1` the edge involution, `⟨a, b⟩ = S₅` connectivity, and `hχ` says `V − E + F = 0`. The
generating vector is `(b, a, (b a)⁻¹)` or `(b, b a, a⁻¹)`, read off the map. -/
theorem no_S5_regular_map_on_torus (a b : Perm (Fin 5)) (hb : b * b = 1) (hb1 : b ≠ 1)
    (hgen : closure ({a, b} : Set (Perm (Fin 5))) = ⊤)
    (hχ : vertices a + faces a b = edges b) : False := by
  have hba := orderOf_ba a b hb
  have hbinv : b⁻¹ = b := inv_eq_of_mul_eq_one_right hb
  rcases regular_map_euler_zero_cases a b hb hb1 hχ with ⟨ha, hab⟩ | ⟨ha, hab⟩ | ⟨ha, hab⟩
  · -- signature (2, 3, 6)
    refine not_generate_236 b a (b * a)⁻¹ hb (ha ▸ pow_orderOf_eq_one a) ?_ (by group) ?_
    · rw [inv_pow, ← hab, ← hba, pow_orderOf_eq_one, inv_one]
    · refine top_le_iff.mp (hgen ▸ closure_le _ |>.mpr ?_)
      intro w hw
      rcases hw with h | h <;> rw [h]
      · exact subset_closure (by simp)
      · exact subset_closure (by simp)
  · -- signature (2, 4, 4)
    refine not_generate_244 b a (b * a)⁻¹ hb (ha ▸ pow_orderOf_eq_one a) ?_ (by group) ?_
    · rw [inv_pow, ← hab, ← hba, pow_orderOf_eq_one, inv_one]
    · refine top_le_iff.mp (hgen ▸ closure_le _ |>.mpr ?_)
      intro w hw
      rcases hw with h | h <;> rw [h]
      · exact subset_closure (by simp)
      · exact subset_closure (by simp)
  · -- signature (2, 3, 6) with the roles of `a` and `b a` exchanged
    refine not_generate_236 b (b * a) a⁻¹ hb ?_ ?_ ?_ ?_
    · rw [← hab, ← hba, pow_orderOf_eq_one]
    · rw [inv_pow, ← ha, pow_orderOf_eq_one, inv_one]
    · rw [← mul_assoc, hb, one_mul, mul_inv_cancel]
    · refine top_le_iff.mp (hgen ▸ closure_le _ |>.mpr ?_)
      intro w hw
      rcases hw with h | h <;> rw [h]
      · have h1 : a⁻¹ ∈ closure ({b, b * a, a⁻¹} : Set (Perm (Fin 5))) :=
          subset_closure (by simp)
        simpa using inv_mem h1
      · exact subset_closure (by simp)

end QOU.BringsSurface.S5RegularMapTorus
