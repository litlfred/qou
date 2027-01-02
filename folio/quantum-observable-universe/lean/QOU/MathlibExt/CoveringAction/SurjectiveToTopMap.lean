import QOU.Transcendental.MathlibExt.CoveringAction.OfMulAction

/-!
# CoveringAction: `realizationAction`

* `realizationAction`: the action on the realization.
* `surjective_toTop_map`
* `isQuotientMap_toTop_map`
* `nonDegenerate_of_orbits`: a nondegenerate simplex has a nondegenerate image.
* `toTop_map_eq_iff`: the fibres of the realization are the orbits.
-/

open CategoryTheory Opposite Simplicial Topology

universe u v

namespace SSet

open TopCat

variable {G : Type v} [Group G] {E K : SSet.{u}} {D : Type u} (ρ : G →* End E)

/-- The action on the realization. -/
@[reducible] noncomputable def realizationAction : MulAction G (toTop.obj E) where
  smul g x := toTop.map (ρ g).asHom x
  one_smul x := by
    change toTop.map (ρ 1).asHom x = x
    rw [map_one]
    exact ConcreteCategory.congr_hom (toTop.map_id E) x
  mul_smul g h x := by
    change toTop.map (ρ (g * h)).asHom x = toTop.map (ρ g).asHom (toTop.map (ρ h).asHom x)
    rw [map_mul]
    exact ConcreteCategory.congr_hom (toTop.map_comp (ρ h).asHom (ρ g).asHom) x

variable {ρ} {p : E ⟶ K}

theorem surjective_toTop_map (h : ∀ n, Function.Surjective (p.app (op ⦋n⦌))) :
    Function.Surjective (toTop.map p) := fun b => by
  obtain ⟨n, x, t, rfl⟩ := exists_pointOf b
  obtain ⟨y, rfl⟩ := h n x
  exact ⟨pointOf y t, toTop_map_pointOf p y t⟩

theorem isQuotientMap_toTop_map (h : ∀ n, Function.Surjective (p.app (op ⦋n⦌))) :
    IsQuotientMap (toTop.map p) := by
  refine ⟨isCoinducing_iff.mpr fun U =>
    ⟨fun hU => ?_, fun hU => hU.preimage (toTop.map p).hom.continuous⟩, surjective_toTop_map h⟩
  rw [isOpen_iff] at hU ⊢
  intro n x
  obtain ⟨y, rfl⟩ := h n x
  convert hU n y using 1
  ext t
  exact iff_of_eq (congrArg (· ∈ U) (toTop_map_pointOf p y t).symm)

section

variable (surj : ∀ n, Function.Surjective (p.app (op ⦋n⦌)))
  (orb : ∀ n (x y : E _⦋n⦌), p.app _ x = p.app _ y ↔ ∃ g, (ρ g).asHom.app _ x = y)

include surj orb

/-- A nondegenerate simplex has a nondegenerate image. -/
theorem nonDegenerate_of_orbits {n : ℕ} {y : E _⦋n⦌} (hy : y ∈ E.nonDegenerate n) :
    p.app _ y ∈ K.nonDegenerate n := by
  intro h
  refine hy ?_
  rw [mem_degenerate_iff] at h ⊢
  obtain ⟨m, hm, σ, hσ, z, hz⟩ := h
  obtain ⟨w, rfl⟩ := surj m z
  rw [← NatTrans.naturality_apply] at hz
  obtain ⟨g, hg⟩ := (orb n _ _).mp hz
  exact ⟨m, hm, σ, hσ, (ρ g).asHom.app _ w, (NatTrans.naturality_apply (ρ g).asHom σ.op w).symm.trans hg⟩

/-- The fibres of the realization are the orbits. -/
theorem toTop_map_eq_iff (a b : toTop.obj E) :
    toTop.map p a = toTop.map p b ↔ ∃ g, toTop.map (ρ g).asHom a = b := by
  constructor
  · intro h
    obtain ⟨n, y, s, hy, hs, rfl⟩ := exists_normalForm a
    obtain ⟨m, z, t, hz, ht, rfl⟩ := exists_normalForm b
    rw [toTop_map_pointOf, toTop_map_pointOf] at h
    have e := normalForm_unique (nonDegenerate_of_orbits surj orb hy) hs
      (nonDegenerate_of_orbits surj orb hz) ht h
    obtain rfl := congrArg Sigma.fst e
    have e' := eq_of_heq (Sigma.mk.inj e).2
    obtain rfl := congrArg Prod.snd e'
    obtain ⟨g, rfl⟩ := (orb n _ _).mp (congrArg Prod.fst e')
    exact ⟨g, toTop_map_pointOf _ _ _⟩
  · rintro ⟨g, rfl⟩
    obtain ⟨n, y, s, rfl⟩ := exists_pointOf a
    rw [toTop_map_pointOf, toTop_map_pointOf, toTop_map_pointOf, (orb n _ _).mpr ⟨g, rfl⟩]

end

end SSet
