import QOU.Transcendental.HyperbolicVolume.Cocycle.VolCSingle

set_option autoImplicit false

/-!
# The straight volume cocycle

For a singular 3-simplex `σ` in `H³`, `volCochain σ` is the signed volume of its straightening:
the volume of the geodesic simplex on its vertices (which is the image of `str σ`), with the
sign of the orientation of the four lifted vertices. It is

* linear on real chains (`volC`),
* zero on every boundary of a singular 4-chain (`volC_bdry`), by a Plücker relation and the
  pointwise cancellation of `QOU.Core.HyperbolicVolume.Cancel`, integrated over `H³`,
* invariant under `SL₂(ℂ)` (`volCochain_smulH`), and
* bounded by `Cl₂(π/3)` in absolute value (`abs_volCochain_le`).

The statements are split one per module, in this order:

* `liftH_c` (QOU.Transcendental.HyperbolicVolume.Cocycle.LiftHC)
* `range_str_eq` (QOU.Transcendental.HyperbolicVolume.Cocycle.RangeStrEq)
* `volCochain_eq` (QOU.Transcendental.HyperbolicVolume.Cocycle.VolCochainEq)
* `vol_geodSimplex_lt_top` (QOU.Transcendental.HyperbolicVolume.Cocycle.VolGeodSimplexLtTop)
* `abs_sVol_le` (QOU.Transcendental.HyperbolicVolume.Cocycle.AbsSVolLe)
* `abs_volCochain_le` (QOU.Transcendental.HyperbolicVolume.Cocycle.AbsVolCochainLe)
* `sVol_smulH` (QOU.Transcendental.HyperbolicVolume.Cocycle.SVolSmulH)
* `volCochain_smulH` (QOU.Transcendental.HyperbolicVolume.Cocycle.VolCochainSmulH)
* `measurable_liftH` (QOU.Transcendental.HyperbolicVolume.Cocycle.MeasurableLiftH)
* `measurableSet_geodSimplex` (QOU.Transcendental.HyperbolicVolume.Cocycle.MeasurableSetGeodSimplex)
* `vol_badSet` (QOU.Transcendental.HyperbolicVolume.Cocycle.VolBadSet)
* `sum_faces_indicator` (QOU.Transcendental.HyperbolicVolume.Cocycle.SumFacesIndicator)
* `sum_sVol_faces` (QOU.Transcendental.HyperbolicVolume.Cocycle.SumSVolFaces)
* `verts_face` (QOU.Transcendental.HyperbolicVolume.Cocycle.VertsFace)
* `sum_volCochain_face` (QOU.Transcendental.HyperbolicVolume.Cocycle.SumVolCochainFace)
* `volC_bdry` (QOU.Transcendental.HyperbolicVolume.Cocycle.VolCBdry)
* `volC_single` (QOU.Transcendental.HyperbolicVolume.Cocycle.VolCSingle)
-/
