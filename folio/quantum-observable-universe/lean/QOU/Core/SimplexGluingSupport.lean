import QOU.Core.SimplexGluing

/-!
# QOU.Core.SimplexGluingSupport — gluing depends only on the nonzero coordinates

If a point is glued to another one, then so is every point with no more nonzero coordinates, by the same
bijection of the vertices (`Glue.Rel.exists_perm_support`).
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing.Glue

open Point

variable {T I R : Type*} [Fintype I] [DecidableEq I] [CommRing R] [LinearOrder R] {c : ℕ}
  {G : Glue T I}

/-- **Gluing depends only on the nonzero coordinates.** -/
theorem Rel.exists_perm_support {x y : T × Point I R c} (h : Rel G x y) :
    ∃ τ : Equiv.Perm I, y.2 = x.2.map τ ∧
      ∀ p : Point I R c, p.supp ⊆ x.2.supp → Rel G (x.1, p) (y.1, p.map τ) := by
  induction h with
  | rel _ _ h =>
    obtain ⟨hG, hk⟩ := h
    rename_i k σ p
    refine ⟨σ, rfl, fun p' hp => .rel _ _ (.mk hG ?_)⟩
    by_contra h
    exact mem_supp.1 (hp (mem_supp.2 h)) hk
  | refl => exact ⟨1, rfl, fun _ _ => Rel.refl _⟩
  | symm a b _ ih =>
    obtain ⟨τ, h, ih⟩ := ih
    have h1 : ∀ p : Point I R c, (p.map τ⁻¹).map τ = p := fun p =>
      Point.ext (funext fun i => congrArg p.coord (τ.apply_symm_apply i))
    refine ⟨τ⁻¹, ?_, fun p hp => ?_⟩
    · rw [h]
      exact Point.ext (funext fun i => (congrArg a.2.coord (τ.symm_apply_apply i)).symm)
    · have h2 := ih (p.map τ⁻¹) fun i hi => ?_
      · rw [h1] at h2; exact h2.symm
      · have h3 : τ i ∈ b.2.supp := hp (mem_supp.2 (show p.coord (τ i) ≠ 0 from (mem_supp (p := p.map τ⁻¹)).1 hi))
        rw [h] at h3
        exact mem_supp.2 (by have := mem_supp.1 h3; rwa [map_coord] at this)
  | trans a b _ _ _ ih ih' =>
    obtain ⟨τ, h, ih⟩ := ih
    obtain ⟨τ', h', ih'⟩ := ih'
    refine ⟨τ' * τ, by rw [h', h]; rfl, fun p hp => (ih p hp).trans (ih' (p.map τ) ?_)⟩
    rw [h, supp_map, supp_map]
    exact Finset.map_subset_map.2 hp

end QOU.Core.SimplexGluing.Glue
