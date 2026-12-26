import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pontryagin-invariant-twice-milnor",
  title:
    "Pontryagin's invariant of the characteristic maps of two three-component links is twice the difference of their Milnor triple linking numbers",
  lean: {
    ref: "qou:QOU.TripleLinking.pontryagin_eq_two_milnor",
    validation: "not_checked",
  },
  cites: ["dgkmsv2009", "milnor1954"],
  proofs: ["prf:pontryagin-invariant-twice-milnor"],
  tags: [
    "milnor-invariant",
    "triple-linking",
    "pontryagin-invariant",
    "characteristic-map",
    "three-torus",
    "link-invariant",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "New block for a QOU.Core Lean module with no block (bean qou-whlc, epic qou-qm2d). " +
        "Module: lean/QOU/Transcendental/FluidDynamics/TripleLinking/PontryaginMilnor.lean (theorem in PontryaginMilnor/PontryaginEqTwoMilnor.lean; " +
        "definitions Link3, HasLinking, IsMilnor, char, IsPontryagin, deg3 in LinkInvariants/Defs.lean), with the ring identities in " +
        "lean/QOU/Core/TripleLinking/{CharacteristicMap, CircleConjugation, CommutatorPairing, CommutatorRatio, FrameCoordinates, " +
        "GroupCancellation, InvariantField, MaurerCartan, PeriodicFract, QuaternionCoordinates, RotatingCircle}.lean; no sorry and no axiom " +
        "(lexical scan of both folders, comments stripped). Both items are pontryagin_eq_two_milnor (the lean.ref). Steps: exists_isDegree " +
        "(an integer degree for maps T^3 -> S^3, additive under pointwise products, via vol3_add), exists_law (the characteristic maps of two links " +
        "are conjugate by a map of degree zeta - zeta' + q i + p j with i, j even), Link3.isMilnor_iff (mu = -zeta(Z)/2, with dcomm_law as the " +
        "Heisenberg composition law), IsConjTwist.isPontryagin, pontryagin_modEq (nu is defined exactly modulo 2 gcd(p, q, r)). " +
        "The first statement of DGKMSV Theorem A (degrees p, q, r of the characteristic map on the 2-tori) is QOU.TripleLinking.degrees_charMap, " +
        "its computation degInt_charMap enters the proof through Link3.sphMap. The Lean defines nu by conjugation with a map T^3 -> S^3 instead of the source's difference cocycle, and its " +
        "proof is new (conjugation instead of the difference cocycle). Not shown: that the loop-group definition of mu used here agrees with the " +
        "braid-colouring definition of prop:milnor-triple-number. The 1941 Pontryagin classification paper is not in references.bib " +
        "(pontryagin1934 is a different paper).",
    },
  ],
});
