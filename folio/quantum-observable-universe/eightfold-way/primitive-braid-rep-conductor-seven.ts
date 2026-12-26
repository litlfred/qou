import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:primitive-braid-rep-conductor-seven",
  title: "A primitive complex three-dimensional braid representation has conductor seven",
  lean: {
    ref: "qou:QOU.EightfoldWay.PrimitiveBraidRepConductorSeven.primitive_conductor_seven_steps",
  },
  uses: [],
  cites: ["blichfeldt1917"],
  tags: ["eightfold-way", "braid-group", "conductor"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb). Sorry-free; axioms propext, Classical.choice, Quot.sound." },
    { kind: "note", date: "2026-12-26", body: "Restated under standing rule 2026-12-11 case 2 after the 2026-12-25/26 agreement fails: 'not real' corrected to 'not projectively self-dual' (the A5 twist sigma_i -> i of B3 -> PSL(2,5) = A5 -> SO(3) is primitive, non-real, conductor 5; checked 2026-12-26); Blichfeldt's list and the linearity/reality of A5's projective 3-dim representations are named cited inputs; lean.ref is the new bundle PrimitiveBraidRepConductorSeven.primitive_conductor_seven_steps; proof rewritten as an explanation." },
  ],
});
