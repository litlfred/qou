/-!
# QOU.Observations.ParticleNetworkVisualizerState — evolving particle & vortex network state

**Sibling-resolution stub** for content block
[`def:viz-particle-network`](viz-particle-network.md). The buildable
formalization lives in
[`QOU/Observations/VisualizerState.lean`](../../quantum-observable-universe/lean/QOU/Observations/VisualizerState.lean).

Canonical declarations:

```lean
inductive QOU.Observations.ParticleNetworkPreset
  | slitLatticeTransit
  | leptonLinkCluster
  | tetrahedralAlphaK4
  | vortexFilamentReconnection
  | huygensTautochroneRace

structure QOU.Observations.ParticleNetworkVisualizerState (R : Type*) where
  preset             : QOU.Observations.ParticleNetworkPreset
  coreAetherQ        : R
  screeningLengthFm  : R
  stepDtFmOverC      : R
  nodeCount          : ℕ
  totalLinkingNumber : ℤ
```

-- Ref: [enciso2017] A. Enciso, D. Peralta-Salas, Navier-Stokes vortex reconnection, 2017.
-- Ref: [scheeler2014] M. W. Scheeler et al., PNAS 111 (2014), 15356–15361.
-/

set_option autoImplicit false
