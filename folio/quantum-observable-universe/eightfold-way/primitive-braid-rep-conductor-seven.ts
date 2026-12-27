import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:primitive-braid-rep-conductor-seven",
  title: "A primitive non-self-dual three-dimensional braid representation has conductor seven",
  lean: {
    ref: "qou:MathlibExt.BraidThreeDimThree.conductor_seven_complete",
  },
  uses: [],
  cites: ["blichfeldt1917"],
  tags: ["eightfold-way", "braid-group", "conductor"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Proved in Lean over every field of characteristic zero, without cited input (bean qou-cnd7). Bundle conductor_seven_complete: (1) conductor_seven for absolutely irreducible pairs, (2) over the complex numbers with plain irreducibility (Schur), (3) existence (Witness.lean, 42 roots). Axioms propext, Classical.choice, Quot.sound; no native_decide." },
    { kind: "note", date: "2026-12-27", body: "Lean hypotheses: IsIrreduciblePair and HasScalarCommutant (absolute irreducibility), FiniteUpToScalars, not IsMonomialPair, not IsProjectivelySelfDual (nondegenerate bilinear form multiplied by one scalar x by both generators; a character of B3 takes the same value on both). Files QOU/MathlibExt/BraidThreeDimThree: NormalForm, FiniteImage, ReflectionOrbit (integrality, invariant Hermitian form), IntegerPair, CellCertificate and CubicCells (inequalities by kernel decision), ConjugateBound, ConductorSeven, Witness, OverComplex." },
    { kind: "note", date: "2026-12-27", body: "The scope note's monomial representation is MathlibExt.MonomialBraidWitness (imprimitive_commutant_scalar, imprimitive_not_self_dual). A second, partial route by finite groups stays in Lean: PrimitiveBraidRepConductorSeven.primitive_conductor_seven_steps." },
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb). Sorry-free; axioms propext, Classical.choice, Quot.sound." },
    { kind: "note", date: "2026-12-26", body: "Restated under standing rule 2026-12-11 case 2 after the 2026-12-25/26 agreement fails: 'not real' corrected to 'not projectively self-dual' (the A5 twist sigma_i -> i of B3 -> PSL(2,5) = A5 -> SO(3) is primitive, non-real, conductor 5; checked 2026-12-26); Blichfeldt's list and the linearity/reality of A5's projective 3-dim representations are named cited inputs; lean.ref is the new bundle PrimitiveBraidRepConductorSeven.primitive_conductor_seven_steps; proof rewritten as an explanation." },
    { kind: "note", date: "2026-12-26", body: "Round-2 fix (2026-12-26 review): the A5 input is now cited (schur1911 for the multiplier Z/2, atlas1985 for the character tables of A5 and 2.A5, with the lifting argument spelled out in the proof); proof says only the finite-group steps are checked in Lean; title says non-self-dual." },
  ],
});
