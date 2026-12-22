import QOU.Transcendental.Topology.HopfVolumeZero
import QOU.MassTheory.nucleon_borromean_topology

/-!
# `HopfVolumeZero`, step 2 of 2: `nucleon_borromean_topology_of_volume`

Split from `QOU.Transcendental.Topology.HopfVolumeZero` so that each module carries one
archimedean step (strangler ratchet `transcendental-per-theorem`). The overview is in
the root file.

Archimedean step: T3 nucleon_borromean_topology_of_volume
-/

namespace QOU.Transcendental.Topology.HopfVolumeZero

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
