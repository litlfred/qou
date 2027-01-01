import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:jucys-murphy-c2-specht-regular-trace",
  renamedFrom: ["lem:piece-a-specht-character-trace"],
  title: "Trace of the quadratic Jucys--Murphy central element $C_2 = \\sum_i L_i^2$ on Specht modules and the regular representation",
  lean: {
    ref: "qou:QOU.BraidKnot.PieceA.centralC2_trace_specht_and_regular",
    validation: "leanok",
  },
  uses: ["prop:hecke-jucys-murphy-central-spectrum"],
  proofs: ["prf:jucys-murphy-c2-specht-regular-trace"],
  cites: ["macdonald1995", "jucys1974", "murphy1992", "sagan2001", "serre1977"],
  tags: ["jucys-murphy", "central-element", "specht-module", "regular-representation", "cell-content"],
});
