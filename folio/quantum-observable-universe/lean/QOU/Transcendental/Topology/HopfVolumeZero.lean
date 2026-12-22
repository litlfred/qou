import QOU.Transcendental.Topology.HopfComplement
import QOU.Transcendental.Topology.CirclePowCovering
import Mathlib.Topology.Category.TopCat.Basic
import QOU.MassTheory.nucleon_borromean_topology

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

`hopf_volume_zero`: every such volume vanishes on the Hopf-link complement.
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
abbrev modelTop : TopCat.{0} := TopCat.of HopfComplement.Model

/-- The Hopf-link complement, as a space. -/
abbrev hopfTop : TopCat.{0} := TopCat.of HopfComplement.hopfComplement

/-- The double cover `(u, v, t) ↦ (u², v, t)` of the model. -/
noncomputable def doubleCover : HopfComplement.Model → HopfComplement.Model :=
  Prod.map (CirclePowCovering.powMap 2) id

theorem doubleCover_isCoveringMap : IsCoveringMap doubleCover :=
  CirclePowCovering.isCoveringMap_prodMap_id (CirclePowCovering.powMap_isCoveringMap 2 two_pos)

theorem doubleCover_fiber_card (y : HopfComplement.Model) :
    Nat.card (doubleCover ⁻¹' {y}) = 2 := by
  obtain ⟨u, r⟩ := y
  rw [doubleCover, CirclePowCovering.prodMap_id_fiber_card,
    CirclePowCovering.powMap_fiber_card 2 two_pos]

/-- **Thurston: the Hopf-link complement has volume zero**, for every volume that
is invariant under homeomorphism and multiplicative under finite covers. -/
theorem hopf_volume_zero (V : CoverMultiplicativeVolume) : V.vol hopfTop = 0 := by
  have h2 : V.vol modelTop = (2 : ℕ) * V.vol modelTop :=
    V.cover_mul modelTop modelTop doubleCover 2 doubleCover_isCoveringMap two_pos
      doubleCover_fiber_card
  have hm : V.vol modelTop = 0 := by push_cast at h2; linarith
  rw [V.homeo_invariant hopfTop modelTop HopfComplement.hopfComplementHomeo, hm]

/-- **`lem:nucleon-borromean-topology` with the volume input derived.** For any
volume `V` that is invariant under homeomorphism and multiplicative under finite
covers, take `Vol(L_Hopf) = V(S³ ∖ L_Hopf)`. Under the mass decomposition
`m = c · Vol + m_Skein`, the volume term of the Hopf binding vanishes and its mass
is the Skein term alone. -/
theorem nucleon_borromean_topology_of_volume (V : CoverMultiplicativeVolume)
    {c mass_volume mass_skein mass_total : ℝ}
    (h_mass_volume : mass_volume = V.vol hopfTop * c)
    (h_mass_total : mass_total = mass_volume + mass_skein) :
    V.vol hopfTop = 0 ∧ mass_volume = 0 ∧ mass_total = mass_skein :=
  QOU.MassTheory.nucleon_borromean_topology (hopf_volume_zero V) h_mass_volume h_mass_total

end QOU.Transcendental.Topology.HopfVolumeZero
