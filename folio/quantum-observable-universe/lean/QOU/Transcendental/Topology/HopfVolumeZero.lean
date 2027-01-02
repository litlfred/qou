import QOU.Transcendental.Topology.HopfComplement
import QOU.Transcendental.Topology.CirclePowCovering.IsCoveringMap
import QOU.Transcendental.Topology.CirclePowCovering.FiberCard
import Mathlib.Topology.Category.TopCat.Basic

/-!
# The Hopf-link complement has volume zero (Thurston, Gromov)

Thurston [thurston1978, Ch. 6] gives `Vol(S³ ∖ L_Hopf) = 0`: the complement is
Seifert-fibred, so its Gromov norm, and with it the hyperbolic volume
`v₃ · ‖M‖`, vanishes. The mechanism is a self-cover of degree `d > 1`: Gromov's
norm multiplies by the degree under finite covers, so `‖M‖ = d · ‖M‖`.

This file proves the topological half and keeps the analytic half as a stated
hypothesis:

* **Proved.** `S³ ∖ L_Hopf ≅ S¹ × S¹ × (0, 1)`
  (`HopfComplement.hopfComplementHomeo`), and `(u, v, t) ↦ (u², v, t)` is a
  covering map of that space onto itself whose fibres all have two points
  (`CirclePowCovering`).
* **Hypothesis (cited, not proved).** `CoverMultiplicativeVolume`: a real-valued
  volume on topological spaces that is invariant under homeomorphism and
  multiplies by `d` under a covering map whose fibres all have `d > 0` points.
  For the Gromov norm this is Gromov's theorem [gromov1982, §0.2]; Mathlib has
  no singular `ℓ¹` homology in which to prove it.

`hopf_volume_zero`: every such volume vanishes on the Hopf-link complement. The
consequence for `lem:nucleon-borromean-topology` is in `HopfVolumeZero/NucleonBorromean`.

Archimedean step: T3 hopf_volume_zero
-/

namespace QOU.Transcendental.Topology.HopfVolumeZero

open QOU.Transcendental.Topology

/-- A volume on topological spaces that is invariant under homeomorphism and
multiplicative under finite covers (Gromov's property of the simplicial volume,
hence of the hyperbolic volume `v₃ · ‖M‖`). Stated hypothesis, cited. -/
structure CoverMultiplicativeVolume where
  /-- The volume of a space. -/
  vol : TopCat.{0} → ℝ
  /-- Homeomorphic spaces have the same volume. -/
  homeo_invariant : ∀ X Y : TopCat.{0}, (X ≃ₜ Y) → vol X = vol Y
  /-- A covering map with all fibres of size `d > 0` multiplies the volume by `d`. -/
  cover_mul : ∀ (X Y : TopCat.{0}) (f : X → Y) (d : ℕ), IsCoveringMap f → 0 < d →
    (∀ y, Nat.card (f ⁻¹' {y}) = d) → vol X = d * vol Y

/-- The model space `S¹ × S¹ × (0, 1)`, as a space. -/
noncomputable abbrev modelTop : TopCat.{0} := TopCat.of HopfComplement.Model

/-- The Hopf-link complement, as a space. -/
noncomputable abbrev hopfTop : TopCat.{0} := TopCat.of HopfComplement.hopfComplement

/-- The double cover `(u, v, t) ↦ (u², v, t)` of the model. -/
noncomputable def doubleCover : HopfComplement.Model → HopfComplement.Model :=
  Prod.map (CirclePowCovering.powMap 2) id

/-- **Thurston: the Hopf-link complement has volume zero**, for every volume that
is invariant under homeomorphism and multiplicative under finite covers. -/
theorem hopf_volume_zero (V : CoverMultiplicativeVolume) : V.vol hopfTop = 0 := by
  -- A covering map times the identity of a space is a covering map, with the same
  -- fibres (Mathlib has no covering-map constructions; proved here in place).
  have evProd : ∀ {E X Y I : Type} [TopologicalSpace E] [TopologicalSpace X]
      [TopologicalSpace Y] [TopologicalSpace I] {f : E → X} {x : X},
      IsEvenlyCovered f x I → ∀ y : Y, IsEvenlyCovered (Prod.map f (id : Y → Y)) (x, y) I := by
    intro E X Y I _ _ _ _ f x h y
    obtain ⟨hI, U, hxU, hU, hfU, H, hH⟩ := h
    refine ⟨hI, U ×ˢ Set.univ, ⟨hxU, trivial⟩, hU.prod isOpen_univ,
      (hfU.prod isOpen_univ : IsOpen ((f ⁻¹' U) ×ˢ (Set.univ : Set Y))), ?_⟩
    refine ⟨
      { toFun := fun p =>
          (⟨((H ⟨p.1.1, p.2.1⟩).1.1, p.1.2), ⟨(H ⟨p.1.1, p.2.1⟩).1.2, trivial⟩⟩,
            (H ⟨p.1.1, p.2.1⟩).2)
        invFun := fun q =>
          ⟨((H.symm (⟨q.1.1.1, q.1.2.1⟩, q.2)).1, q.1.1.2),
            ⟨(H.symm (⟨q.1.1.1, q.1.2.1⟩, q.2)).2, trivial⟩⟩
        left_inv := fun p => by
          apply Subtype.ext
          simp only [Subtype.coe_eta, Prod.mk.eta, Homeomorph.symm_apply_apply]
        right_inv := fun q => by
          simp only [Subtype.coe_eta, Prod.mk.eta, Homeomorph.apply_symm_apply]
        continuous_toFun := by
          have hc : Continuous fun p : ↥(Prod.map f (id : Y → Y) ⁻¹' U ×ˢ Set.univ) =>
              H ⟨p.1.1, p.2.1⟩ :=
            H.continuous.comp (by fun_prop)
          refine Continuous.prodMk (Continuous.subtype_mk ?_ _) (continuous_snd.comp hc)
          exact Continuous.prodMk (continuous_subtype_val.comp (continuous_fst.comp hc))
            (by fun_prop)
        continuous_invFun := by
          have hc : Continuous fun q : ↥(U ×ˢ (Set.univ : Set Y)) × I =>
              H.symm (⟨q.1.1.1, q.1.2.1⟩, q.2) :=
            H.symm.continuous.comp (by fun_prop)
          exact Continuous.subtype_mk
            (Continuous.prodMk (continuous_subtype_val.comp hc) (by fun_prop)) _ }, ?_⟩
    intro p
    exact Prod.ext (hH _) rfl
  have hcov : IsCoveringMap doubleCover := fun p =>
    (evProd (CirclePowCovering.powMap_isCoveringMap 2 two_pos p.1) p.2).to_isEvenlyCovered_preimage
  have hfib : ∀ y, Nat.card (doubleCover ⁻¹' {y}) = 2 := by
    rintro ⟨u, r⟩
    rw [← CirclePowCovering.powMap_fiber_card 2 two_pos u]
    exact Nat.card_congr
      { toFun := fun p => ⟨p.1.1, congrArg Prod.fst p.2⟩
        invFun := fun e => ⟨(e.1, r), by
          have h := e.2
          simp only [Set.mem_preimage, Set.mem_singleton_iff] at h
          simp [doubleCover, h]⟩
        left_inv := fun p => by
          apply Subtype.ext
          exact Prod.ext rfl (congrArg Prod.snd p.2).symm
        right_inv := fun e => rfl }
  have h2 : V.vol modelTop = (2 : ℕ) * V.vol modelTop :=
    V.cover_mul modelTop modelTop doubleCover 2 hcov two_pos hfib
  have hm : V.vol modelTop = 0 := by push_cast at h2; linarith
  rw [V.homeo_invariant hopfTop modelTop HopfComplement.hopfComplementHomeo, hm]

end QOU.Transcendental.Topology.HopfVolumeZero
