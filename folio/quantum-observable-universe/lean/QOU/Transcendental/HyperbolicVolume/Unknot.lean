import QOU.Transcendental.HyperbolicVolume.Unknot.NotHyperbolicOfSplit

set_option autoImplicit false

/-!
# Split links and the unknot are not hyperbolic

A complete hyperbolic structure on `X` is a surjective covering `H³ → X` whose fibres are orbits of isometries over `X`
(`IsHyperbolicCover`). It has finite volume when a measurable set of finite volume in `H³` covers `X`.

* The complement of a split link in `S³` has no complete hyperbolic structure (`not_hyperbolic_of_split`), because `H³` is
  contractible.
* The complement of the unknot has none of finite volume (`IsUnknot.not_hyperbolic`). It is homeomorphic to `S¹ × ℂ`, so
  the deck group of `H³` is infinite cyclic, and a quotient by a cyclic group has infinite volume
  (`vol_eq_top_of_isometry`).

The volume is needed for the unknot: `S¹ × ℂ` is the quotient of `H³` by a translation, which has infinite volume.

The statements are split one per module, in this order:

* `vol_eq_top_of_isometry` (QOU.Transcendental.HyperbolicVolume.Unknot.VolEqTopOfIsometry)
* `not_hyperbolic_of_circle_prod` (QOU.Transcendental.HyperbolicVolume.Unknot.NotHyperbolicOfCircleProd)
* `IsUnknot.not_hyperbolic` (QOU.Transcendental.HyperbolicVolume.Unknot.IsUnknotNotHyperbolic)
* `not_hyperbolic_of_split` (QOU.Transcendental.HyperbolicVolume.Unknot.NotHyperbolicOfSplit)
-/
