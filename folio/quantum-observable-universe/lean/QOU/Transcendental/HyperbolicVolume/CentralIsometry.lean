import QOU.Transcendental.HyperbolicVolume.CentralIsometry.LinkVolumeTorusLink
import QOU.Transcendental.HyperbolicVolume.CentralIsometry.NotHyperbolicOfCentral
import QOU.Transcendental.HyperbolicVolume.CentralIsometry.EqOneOfPow

set_option autoImplicit false

/-!
# Torus links are not hyperbolic

A group of isometries of `H³` that commutes with an isometry `T`, where `T²` has no fixed point, has infinite covolume. In
suitable coordinates `T²` is a translation or a dilation. The group then keeps all heights, or multiplies each height by a
factor that does not depend on the point, and there is a cylinder or a slab of infinite volume that is disjoint from its
translates.

A circle action on `X` that turns a circle-valued function lifts to a motion of `H³`, which ends in such a `T`. Torus links
and all links of weighted homogeneous functions on `ℂ²` have such an action on their complement.

The statements are split one per module, in this order:

* `vol_cylinder` (QOU.Transcendental.HyperbolicVolume.CentralIsometry.VolCylinder)
* `vol_le_of_disjoint` (QOU.Transcendental.HyperbolicVolume.CentralIsometry.VolLeOfDisjoint)
* `vol_eq_top_of_translation` (QOU.Transcendental.HyperbolicVolume.CentralIsometry.VolEqTopOfTranslation)
* `vol_eq_top_of_dilation` (QOU.Transcendental.HyperbolicVolume.CentralIsometry.VolEqTopOfDilation)
* `exists_conj_similarity` (QOU.Transcendental.HyperbolicVolume.CentralIsometry.ExistsConjSimilarity)
* `vol_eq_top_of_commute` (QOU.Transcendental.HyperbolicVolume.CentralIsometry.VolEqTopOfCommute)
* `exists_fixed_of_involution` (QOU.Transcendental.HyperbolicVolume.CentralIsometry.ExistsFixedOfInvolution)
* `exists_fixed_sq_of_pow` (QOU.Transcendental.HyperbolicVolume.CentralIsometry.ExistsFixedSqOfPow)
* `IsHyperbolicCover.exists_isometryEquiv` (QOU.Transcendental.HyperbolicVolume.CentralIsometry.ExistsIsometryEquiv)
* `IsHyperbolicCover.eq_one_of_fixed` (QOU.Transcendental.HyperbolicVolume.CentralIsometry.EqOneOfFixed)
* `IsHyperbolicCover.eq_one_of_pow` (QOU.Transcendental.HyperbolicVolume.CentralIsometry.EqOneOfPow)
* `IsHyperbolicCover.vol_eq_top_of_central` (QOU.Transcendental.HyperbolicVolume.CentralIsometry.VolEqTopOfCentral)
* `exists_central_deck` (QOU.Transcendental.HyperbolicVolume.CentralIsometry.ExistsCentralDeck)
* `not_hyperbolic_of_circle_flow` (QOU.Transcendental.HyperbolicVolume.CentralIsometry.NotHyperbolicOfCircleFlow)
* `not_hyperbolic_of_central` (QOU.Transcendental.HyperbolicVolume.CentralIsometry.NotHyperbolicOfCentral)
* `not_hyperbolic_of_weighted_homogeneous`
  (QOU.Transcendental.HyperbolicVolume.CentralIsometry.WeightedHomogeneousNotHyperbolic)
* `torusLink_not_hyperbolic` (QOU.Transcendental.HyperbolicVolume.CentralIsometry.TorusLinkNotHyperbolic)
* `isLinkVolume_iff_eq_zero` (QOU.Transcendental.HyperbolicVolume.CentralIsometry.LinkVolume)
* `isLinkVolume_torusLink` (QOU.Transcendental.HyperbolicVolume.CentralIsometry.LinkVolumeTorusLink)
-/
