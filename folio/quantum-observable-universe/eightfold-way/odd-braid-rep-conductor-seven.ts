import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:odd-braid-rep-conductor-seven",
  title: "A non-self-dual three-dimensional braid representation with an odd scalar power has conductor seven",
  lean: {
    ref: "qou:MathlibExt.BraidThreeDimThree.conductor_seven_of_odd",
  },
  uses: ["prop:primitive-braid-rep-conductor-seven"],
  cites: [],
  tags: ["eightfold-way", "braid-group", "conductor"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Proved in Lean without cited input: MathlibExt/BraidThreeDimThree/OddConductor.lean (conductor_seven_of_odd over a field of characteristic zero with cube roots; conductor_seven_of_odd_complex over the complex numbers). Axioms propext, Classical.choice, Quot.sound. Makes the cited inputs (Blichfeldt's list, the imprimitive structure, the spherical bound) behind QOU.EightfoldWay.FlavourOddConductorPremise unnecessary for the implication odd conductor implies 7 over C; that QOU file is not updated, and the premise stays a class with no instance. Cube roots are needed: over Q the s = u = 0 monomial case gives a non-self-dual example of conductor 3 (by hand)." },
  ],
});
