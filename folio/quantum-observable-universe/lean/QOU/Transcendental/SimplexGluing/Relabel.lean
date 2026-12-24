import QOU.Transcendental.SimplexGluing.Space
import QOU.Core.SimplexGluingRelabel

/-!
# SimplexGluing: a relabelled gluing has the same space

* `Glue.IsIso.exists_homeomorph`: renaming the simplices and their vertices gives a homeomorphism of the
  glued spaces: a bijection that is continuous in both directions.

Archimedean step: T3 `Glue.IsIso.exists_homeomorph`
-/

set_option autoImplicit false

open Topology

namespace QOU.Core.SimplexGluing

namespace Glue

variable {T T' V R : Type*} [Fintype V] [DecidableEq V] [CommRing R] [LinearOrder R]
  [TopologicalSpace R] {c : ℕ} {G : Glue T V} {G' : Glue T' V} {e : T ≃ T'} {α : T → Equiv.Perm V}

/-- **Renaming is a homeomorphism.** -/
theorem IsIso.exists_homeomorph (h : IsIso G G' e α) :
    ∃ f : Space G R c ≃ Space G' R c, Continuous f ∧ Continuous f.symm ∧
      ∀ t p, f (pt G t p) = pt G' (e t) (p.map (α t)) := by
  have hco : ∀ i, Continuous fun p : Point V R c => p.coord i := fun i =>
    (continuous_apply i).comp continuous_induced_dom
  have hmap : ∀ σ : Equiv.Perm V, Continuous fun p : Point V R c => p.map σ := fun σ =>
    continuous_induced_rng.2 (continuous_pi fun i => hco (σ.symm i))
  -- The map of a relabelling, and its continuity.
  let F : Space G R c → Space G' R c :=
    Quot.map (fun a => ⟨e a.1, a.2.map (α a.1)⟩) fun _ _ hr => h.rel hr
  let F' : Space G' R c → Space G R c :=
    Quot.map (fun a => ⟨e.symm a.1, a.2.map (α (e.symm a.1))⁻¹⟩) fun _ _ hr => h.symm.rel hr
  have hF : Continuous F := continuous_quot_lift _ (continuous_sigma fun t =>
    continuous_quot_mk.comp ((@continuous_sigmaMk T' (fun _ => Point V R c) _ (e t)).comp (hmap (α t))))
  have hF' : Continuous F' := continuous_quot_lift _ (continuous_sigma fun t =>
    continuous_quot_mk.comp
      ((@continuous_sigmaMk T (fun _ => Point V R c) _ (e.symm t)).comp
        (hmap (α (e.symm t))⁻¹)))
  have h1 : ∀ x, F' (F x) = x := by
    rintro ⟨⟨t, p⟩⟩
    change pt G (e.symm (e t)) ((p.map (α t)).map (α (e.symm (e t)))⁻¹) = pt G t p
    rw [e.symm_apply_apply]
    exact congrArg (pt G t) (Point.ext (funext fun i => congrArg p.coord ((α t).symm_apply_apply i)))
  have h2 : ∀ x, F (F' x) = x := by
    rintro ⟨⟨t, p⟩⟩
    change pt G' (e (e.symm t)) ((p.map (α (e.symm t))⁻¹).map (α (e.symm t))) = pt G' t p
    rw [e.apply_symm_apply]
    exact congrArg (pt G' t) (Point.ext (funext fun i =>
      congrArg p.coord ((α (e.symm t)).apply_symm_apply i)))
  exact ⟨⟨F, F', h1, h2⟩, hF, hF', fun _ _ => rfl⟩

end Glue

end QOU.Core.SimplexGluing
