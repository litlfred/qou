import QOU.Core.SimplexGluing

/-!
# QOU.Core.SimplexGluingRelabel — the same gluing with other names

`Glue.IsIso G G' e α` says that `G'` is the gluing `G` after renaming the simplices by `e` and the vertices
of each simplex `t` by `α t`. Then glued points go to glued points, in both directions. Coordinates in any
ordered commutative ring.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

namespace Glue

variable {T T' V R : Type*} [Fintype V] [DecidableEq V] [CommRing R] [LinearOrder R] {c : ℕ}
  {G : Glue T V} {G' : Glue T' V} {e : T ≃ T'} {α : T → Equiv.Perm V}

omit [Fintype V] [DecidableEq V] in
/-- **A relabelling of gluings**: the simplices by `e`, the vertices of each simplex `t` by `α t`. -/
def IsIso (G : Glue T V) (G' : Glue T' V) (e : T ≃ T') (α : T → Equiv.Perm V) : Prop :=
  ∀ t k t' σ, G t k t' σ ↔ G' (e t) (α t k) (e t') (α t' * σ * (α t)⁻¹)

omit [Fintype V] [DecidableEq V] in
theorem IsIso.symm (h : IsIso G G' e α) : IsIso G' G e.symm fun t => (α (e.symm t))⁻¹ := by
  intro t k t' σ
  rw [h]
  rw [show α (e.symm t') * ((α (e.symm t'))⁻¹ * σ * (α (e.symm t))⁻¹⁻¹) * (α (e.symm t))⁻¹ = σ by
    group]
  simp only [Equiv.apply_symm_apply]
  rw [← Equiv.Perm.mul_apply, mul_inv_cancel, Equiv.Perm.one_apply]

/-- **Glued points go to glued points.** -/
theorem IsIso.rel (h : IsIso G G' e α) {x y : T × Point V R c} (hr : Rel G x y) :
    Rel G' (e x.1, x.2.map (α x.1)) (e y.1, y.2.map (α y.1)) := by
  induction hr with
  | rel _ _ hs =>
    obtain ⟨hG, hk⟩ := hs
    rename_i t t' k σ p
    have hs := Step.mk (G := G') (p := p.map (α t)) ((h _ _ _ _).1 hG)
      ((Point.map_coord _ _ _).trans hk)
    have e1 : (p.map (α t)).map (α t' * σ * (α t)⁻¹) = (p.map σ).map (α t') :=
      Point.ext (funext fun i => by
        change p.coord ((α t).symm ((α t' * σ * (α t)⁻¹).symm i)) = p.coord (σ.symm ((α t').symm i))
        congr 1
        rw [Equiv.symm_apply_eq, Equiv.symm_apply_eq]
        simp [Equiv.Perm.mul_apply])
    rw [e1] at hs
    exact .rel _ _ hs
  | refl => exact Rel.refl _
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih ih' => exact ih.trans ih'

end Glue

end QOU.Core.SimplexGluing
