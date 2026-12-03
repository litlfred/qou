/-!
# QOU.Observations.DoubleSlitVisualizerState — double-slit visualizer state

**Sibling-resolution stub** for content block
[`def:viz-double-slit`](viz-double-slit.md). The buildable
formalization lives in
[`QOU/Observations/VisualizerState.lean`](../../quantum-observable-universe/lean/QOU/Observations/VisualizerState.lean).

Canonical declarations:

```lean
inductive QOU.Observations.DoubleSlitRegime
  | massiveLocalVacuum
  | massiveUniformAether
  | massiveJacksonQBessel
  | photonicGoldenJulia

structure QOU.Observations.DoubleSlitVisualizerState (R : Type*) where
  regime           : QOU.Observations.DoubleSlitRegime
  slitWidthM       : R
  slitSeparationM  : R
  wavelengthM      : R
  maskU            : R
  aetherQ          : R
  reebCoupling     : R
  showHuygensRings : Bool
```

-- Ref: [bach2013] R. Bach et al., New J. Phys. 15 (2013), 033018.
-- Ref: [feynman1965] R. P. Feynman, R. B. Leighton, M. Sands, *The Feynman Lectures on Physics*, Vol. III, Ch. 1.
-/

set_option autoImplicit false
