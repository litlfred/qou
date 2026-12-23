import QOU.Transcendental.MathlibExt.SphereChart.ExistsExtension

set_option autoImplicit false

/-!
# ℝ³ in the three-sphere

Inverse stereographic projection `chart : ℝ³ → S³` is an embedding onto the complement of one point, so every
homeomorphism of `ℝ³` extends to `S³` (`exists_extension`).

The statements are split one per module, in this order:

* `den_pos` (QOU.Transcendental.MathlibExt.SphereChart.DenPos)
* `coord_sq` (QOU.Transcendental.MathlibExt.SphereChart.CoordSq)
* `im_lt_one` (QOU.Transcendental.MathlibExt.SphereChart.ImLtOne)
* `continuous_den` (QOU.Transcendental.MathlibExt.SphereChart.ContinuousDen)
* `isEmbedding_chart` (QOU.Transcendental.MathlibExt.SphereChart.IsEmbeddingChart)
* `range_chart` (QOU.Transcendental.MathlibExt.SphereChart.RangeChart)
* `exists_extension` (QOU.Transcendental.MathlibExt.SphereChart.ExistsExtension)
-/
