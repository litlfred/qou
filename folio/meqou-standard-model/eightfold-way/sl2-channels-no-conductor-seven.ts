import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sl2-channels-no-conductor-seven",
  title: "No spin of the quantum group of sl2 carries the conductor-seven crossing spectrum on a three-dimensional hom space",
  lean: {
    ref: "qou:MathlibExt.BraidThreeDimThree.not_seventh_of_consecutive",
  },
  uses: ["prop:conductor-seven-twist-spectrum"],
  cites: ["kassel1995", "bakalovkirillov2001"],
  tags: ["eightfold-way", "braid-group", "conductor", "twist", "quantum-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "The algebraic step is proved in Lean: MathlibExt/BraidThreeDimThree/ConsecutiveChannels.lean (two_eq_zero_of_consecutive_seventh, not_seventh_of_consecutive), over any commutative ring. The channel eigenvalue formula for U_q(sl2) (Kassel 1995; Bakalov–Kirillov 2001) is classical and cited, not formalised: the Lean covers only the ring lemma, not the application to hom spaces." },
  ],
});
