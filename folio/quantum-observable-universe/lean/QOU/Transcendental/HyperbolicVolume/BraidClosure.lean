import QOU.Transcendental.HyperbolicVolume.BraidClosure.ClosureLinkNotHyperbolicOfLengthLeOne

set_option autoImplicit false

/-!
# Closures of braid words that use each generator at most once are not hyperbolic

Let `w` be a braid word on `k + 1` strands that uses each generator at most once, with any signs and in any order. The
complement in `S³` of its geometric closure has no complete hyperbolic structure of finite volume
(`closureLink_not_hyperbolic`). This covers the words with at most one crossing
(`closureLink_not_hyperbolic_of_length_le_one`) and the four words of the photon `1, σ₀, σ₁, σ₀σ₁⁻¹`.

**Why.** If `w` misses a generator, its closure is split (`split_closureLink`), so there is no complete hyperbolic
structure of any volume (`closureLink_not_hyperbolicCover`). This part needs no bound on the other generators. If `w` uses
every generator, Markov's stabilisation removes the crossings one at a time, and the closure is the unknot
(`isUnknot_of_deltaEquiv`). Its complement is `S¹ × ℂ`, and a quotient of `H³` by a cyclic group has infinite volume.

The statements are split one per module, in this order:

* `AmbientIsotopy.image_carrier` (QOU.Transcendental.HyperbolicVolume.BraidClosure.AmbientIsotopyImageCarrier)
* `isUnknot_of_deltaEquiv` (QOU.Transcendental.HyperbolicVolume.BraidClosure.IsUnknotOfDeltaEquiv)
* `split_closureLink` (QOU.Transcendental.HyperbolicVolume.BraidClosure.SplitClosureLink)
* `closureLink_not_hyperbolicCover` (QOU.Transcendental.HyperbolicVolume.BraidClosure.ClosureLinkNotHyperbolicCover)
* `closureLink_not_hyperbolic` (QOU.Transcendental.HyperbolicVolume.BraidClosure.ClosureLinkNotHyperbolic)
* `closureLink_not_hyperbolic_of_length_le_one` (QOU.Transcendental.HyperbolicVolume.BraidClosure.ClosureLinkNotHyperbolicOfLengthLeOne)
-/
