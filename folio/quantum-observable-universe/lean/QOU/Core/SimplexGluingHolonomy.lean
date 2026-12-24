import QOU.Core.SimplexGluing

/-!
# QOU.Core.SimplexGluingHolonomy — from values on segments to a cocycle on faces

A `Holonomy` of a gluing of simplices with values in a group `Π` gives an element `s t p q` for two
points of one simplex `t`, multiplicative along `p, q, r`, and the same from both sides on a glued face.
The example is the class of the straight segment in the fundamental group of the glued space.

* `Holonomy.exists_cocycle`: it gives a cocycle `κ` on the faces, "from the centre of `t` across the face
  to the centre of `t'`", which has potentials.
* `Holonomy.el_eq`: a homomorphism `φ` whose values on segments come from potentials of a cocycle `el`
  sends `κ` to `el`, up to a choice in each simplex.
* `Holonomy.exists_compare`: two homomorphisms that send `κ` to the same cocycle, up to such choices,
  agree on segments up to a function of the points of the glued space.

These are the algebraic steps of the theorem that the fundamental group carries the universal flat
cocycle. Any group, coordinates in any ordered commutative ring.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Finset

variable {T V R Λ Γ : Type*} [Fintype V] [DecidableEq V] [CommRing R] [LinearOrder R] {c : ℕ}
  [Group Λ] [Group Γ] {G : Glue T V}

/-- **Values on segments**, multiplicative and compatible with the gluing. -/
structure Holonomy (G : Glue T V) (R : Type*) [CommRing R] [LinearOrder R] (c : ℕ) (Λ : Type*)
    [Group Λ] where
  /-- The value on the segment from `p` to `q` in the simplex `t`. -/
  s : T → Point V R c → Point V R c → Λ
  comp : ∀ t p q r, s t p q * s t q r = s t p r
  cross : ∀ t k t' σ, G t k t' σ → ∀ p q : Point V R c, p.coord k = 0 → q.coord k = 0 →
    s t p q = s t' (p.map σ) (q.map σ)

/-- **A centre for each face**, moved to each other by the bijections of the vertices. -/
structure Centres (V R : Type*) [Fintype V] [DecidableEq V] [CommRing R] [LinearOrder R]
    (c : ℕ) where
  /-- The centre of a face. -/
  m : Finset V → Point V R c
  supp : ∀ S, c ≤ S.card → (m S).supp = S
  map : ∀ S (σ : Equiv.Perm V), c ≤ S.card → (m S).map σ = m (S.map σ.toEmbedding)

namespace Holonomy

variable (H : Holonomy G R c Λ) (b : Centres V R c)

theorem self (t : T) (p : Point V R c) : H.s t p p = 1 := mul_eq_left.1 (H.comp t p p p)

theorem inv (t : T) (p q : Point V R c) : (H.s t p q)⁻¹ = H.s t q p :=
  inv_eq_of_mul_eq_one_right ((H.comp t p q p).trans (H.self t p))

/-- `κ` is the cocycle of `H`, for the centre `o` of the simplices. -/
def IsCocycle (o : Point V R c) (κ : T → V → Λ) : Prop :=
  ∀ t k t' σ, G t k t' σ → ∀ p : Point V R c, p.coord k = 0 →
    κ t k = H.s t o p * H.s t' (p.map σ) o

/-- **The cocycle of a holonomy**, with its potentials. -/
theorem exists_cocycle (huniq : ∀ t k t' t'' σ τ, G t k t' σ → G t k t'' τ → t' = t'' ∧ σ = τ) :
    ∃ κ, H.IsCocycle (b.m univ) κ ∧ Glue.IsPotential G c κ fun t S => H.s t (b.m S) (b.m univ) := by
  have key : ∀ t k, ∃ g, ∀ t' σ, G t k t' σ → ∀ p : Point V R c, p.coord k = 0 →
      g = H.s t (b.m univ) p * H.s t' (p.map σ) (b.m univ) := by
    intro t k
    by_cases h : ∃ t' σ, ∃ p : Point V R c, G t k t' σ ∧ p.coord k = 0
    · obtain ⟨t', σ, p, hG, hp⟩ := h
      refine ⟨H.s t (b.m univ) p * H.s t' (p.map σ) (b.m univ), fun t'' τ hG' q hq => ?_⟩
      obtain ⟨rfl, rfl⟩ := huniq _ _ _ _ _ _ hG hG'
      rw [← H.comp t _ p q, H.cross _ _ _ _ hG p q hp hq, mul_assoc, H.comp]
    · exact ⟨1, fun t' σ hG p hp => absurd ⟨t', σ, p, hG, hp⟩ h⟩
  choose κ hκ using key
  refine ⟨κ, fun t k t' σ hG p hp => hκ t k t' σ hG p hp, fun t k t' σ hG S hS hk => ?_⟩
  have h0 : (b.m S).coord k = 0 := by
    by_contra hne
    exact hk (b.supp S hS ▸ Point.mem_supp.2 hne)
  rw [hκ t k t' σ hG _ h0, ← mul_assoc, H.comp, H.self, one_mul, b.map S σ hS]

/-- **A homomorphism whose values on segments come from potentials** sends the cocycle of `H` to the
cocycle of the potentials, up to a choice in each simplex. -/
theorem el_eq (hc : c < Fintype.card V) {κ : T → V → Λ} (hκ : H.IsCocycle (b.m univ) κ)
    {el : T → V → Γ} {pot : T → Finset V → Γ} (hpot : Glue.IsPotential G c el pot) (φ : Λ →* Γ)
    (A : T → Point V R c → Γ)
    (hA : ∀ t k t' σ, G t k t' σ → ∀ p : Point V R c, p.coord k = 0 → A t p = A t' (p.map σ))
    (hφ : ∀ t p q, φ (H.s t p q) = A t p * pot t p.supp * (A t q * pot t q.supp)⁻¹)
    {t : T} {k : V} {t' : T} {σ : Equiv.Perm V} (hG : G t k t' σ) :
    el t k = (A t (b.m univ) * pot t (b.m univ).supp)⁻¹ * φ (κ t k) *
      (A t' (b.m univ) * pot t' (b.m univ).supp) := by
  have hS : c ≤ ({k}ᶜ : Finset V).card := by
    rw [card_compl, card_singleton]; omega
  have hk : k ∉ ({k}ᶜ : Finset V) := by simp
  have h0 : (b.m {k}ᶜ).coord k = 0 := by
    by_contra hne
    exact hk (b.supp _ hS ▸ Point.mem_supp.2 hne)
  have hs : (b.m {k}ᶜ).supp = {k}ᶜ := b.supp _ hS
  rw [hκ t k t' σ hG _ h0, map_mul, hφ, hφ, Point.supp_map, ← hA t k t' σ hG _ h0, hs,
    ← hpot t k t' σ hG _ hS hk]
  group

/-- **Two homomorphisms that send the cocycle of `H` to the same cocycle**, up to a choice in each
simplex, agree on segments up to a function on the points that is the same on glued points. -/
theorem exists_compare {o : Point V R c} {κ : T → V → Λ} (hκ : H.IsCocycle o κ) {el : T → V → Γ} {φ φ' : Λ →* Γ} {γ γ' : T → Γ}
    (h : ∀ t k t' σ, G t k t' σ → el t k = (γ t)⁻¹ * φ (κ t k) * γ t')
    (h' : ∀ t k t' σ, G t k t' σ → el t k = (γ' t)⁻¹ * φ' (κ t k) * γ' t') :
    ∃ a : T → Point V R c → Γ,
      (∀ x y : T × Point V R c, Glue.Rel G x y → a x.1 x.2 = a y.1 y.2) ∧
      (∀ t p q, φ' (H.s t p q) = a t p * φ (H.s t p q) * (a t q)⁻¹) ∧
      ∀ t, a t o = γ' t * (γ t)⁻¹ := by
  refine ⟨fun t p => φ' (H.s t p o) * (γ' t * (γ t)⁻¹) * (φ (H.s t p o))⁻¹, ?_, ?_, ?_⟩
  · intro x y hxy
    induction hxy with
    | rel _ _ hs =>
      obtain ⟨hG, hk⟩ := hs
      rename_i t t' k σ p
      dsimp only
      have e : H.s t p o * κ t k = H.s t' (p.map σ) o := by
        rw [hκ t k t' σ hG p hk, ← mul_assoc, H.comp, H.self, one_mul]
      have e1 := (h t k t' σ hG).symm.trans (h' t k t' σ hG)
      have e2 : φ' (κ t k) = γ' t * (γ t)⁻¹ * φ (κ t k) * γ t' * (γ' t')⁻¹ := by
        rw [eq_mul_inv_iff_mul_eq, mul_assoc (γ' t), mul_assoc (γ' t), e1]
        group
      rw [← e, map_mul, map_mul, e2]
      group
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih ih' => exact ih.trans ih'
  · intro t p q
    dsimp only
    rw [← H.comp t p o q, ← H.inv t q o, map_mul, map_mul, map_inv, map_inv]
    group
  · intro t
    dsimp only
    rw [H.self, map_one, map_one, inv_one, one_mul, mul_one]

end Holonomy

end QOU.Core.SimplexGluing
