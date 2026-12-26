import QOU.Transcendental.SimplexGluing.DrawnTriangle

/-!
# SimplexGluing: maps of the plane that act on the pillowcase

* `exists_pillow_action`: a homeomorphism of the plane that respects the orbits and the integral points, together with
  its inverse, acts on the pillowcase without its corners by a homeomorphism.

Archimedean step: T3 `exists_pillow_action`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

/-- **A homeomorphism of the plane that respects the orbits acts on the pillowcase.** -/
theorem exists_pillow_action (f : ℝ × ℝ ≃ ℝ × ℝ) (cf : Continuous f) (cf' : Continuous f.symm)
    (hf : ∀ {x y}, PillowRel x y → PillowRel (f x) (f y))
    (hf' : ∀ {x y}, PillowRel x y → PillowRel (f.symm x) (f.symm y))
    (hc : ∀ x, (Pillowcase.mk (f x)).IsCorner ↔ (Pillowcase.mk x).IsCorner) :
    ∃ T : OpenPillow ≃ OpenPillow, Continuous T ∧ Continuous T.symm ∧
      (∀ z x, z.1 = Pillowcase.mk x → (T z).1 = Pillowcase.mk (f x)) ∧
        ∀ z x, z.1 = Pillowcase.mk x → (T.symm z).1 = Pillowcase.mk (f.symm x) := by
  obtain ⟨cm, -, -, -⟩ := pillow_topology
  -- One direction.
  have key : ∀ g : ℝ × ℝ → ℝ × ℝ, Continuous g → (∀ {x y}, PillowRel x y → PillowRel (g x) (g y)) →
      (∀ x, (Pillowcase.mk (g x)).IsCorner ↔ (Pillowcase.mk x).IsCorner) → ∃ T : OpenPillow → OpenPillow,
        Continuous T ∧ ∀ z x, z.1 = Pillowcase.mk x → (T z).1 = Pillowcase.mk (g x) := by
    intro g cg hg hgc
    let G : Pillowcase ℝ → Pillowcase ℝ := Quot.lift (fun x => Pillowcase.mk (g x)) fun x y h =>
      Pillowcase.mk_eq_iff.2 (hg h)
    have cG : Continuous G := continuous_quot_lift _ (cm.comp cg)
    have hG : ∀ z : OpenPillow, ¬(G z.1).IsCorner := by
      rintro ⟨z, hz⟩
      obtain ⟨x, rfl⟩ := Quot.exists_rep z
      exact fun h => hz ((hgc x).1 h)
    exact ⟨fun z => ⟨G z.1, hG z⟩, (cG.comp continuous_subtype_val).subtype_mk _, fun z x e => by
      change G z.1 = _; rw [e]; rfl⟩
  obtain ⟨T, cT, hT⟩ := key f cf hf hc
  obtain ⟨S, cS, hS⟩ := key f.symm cf' hf' fun x => by rw [← hc, f.apply_symm_apply]
  have rep : ∀ z : OpenPillow, ∃ x, z.1 = Pillowcase.mk x := fun z => by
    obtain ⟨x, hx⟩ := Quot.exists_rep z.1
    exact ⟨x, hx.symm⟩
  refine ⟨⟨T, S, fun z => ?_, fun z => ?_⟩, cT, cS, hT, hS⟩
  · obtain ⟨x, hx⟩ := rep z
    exact Subtype.ext (by rw [hS _ _ (hT z x hx), f.symm_apply_apply, hx])
  · obtain ⟨x, hx⟩ := rep z
    exact Subtype.ext (by rw [hT _ _ (hS z x hx), f.apply_symm_apply, hx])

end QOU.Core.SimplexGluing
