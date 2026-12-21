import QOU.Transcendental.BringsSurface.OhtsukiKappaDependence.Ohtsuki41GradeZero
import QOU.BringsSurface.DominationTowers
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier
import QOU.BringsSurface.OhtsukiKappaFormal
import QOU.Core.OhtsukiKappaDependence

/-!
# QOU.AlgebraicSubstrate.OhtsukiKappaDependence — real κ data on the graded tower: the archimedean step

The algebraic part of this module lives in `QOU.Core.OhtsukiKappaDependence` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `kappa1_4_1_eq_sym` (kept with it, because their statements or proofs are analytic or use it: `kappa1_4_1`, `kappa2_4_1`, `kappa2_4_1_eq_sym`, `kappa_4_1_relation`, `kappa_tail_annihilated`, `kappa1_4_1_pos`, `kappa2_4_1_pos`, `ohtsuki_4_1_grade_zero`). Every declaration whose statement and proof are algebraic lives in Core.

This file is split into a chain under `OhtsukiKappaDependence/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
