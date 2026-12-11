import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-difference-hypertranscendence-galois-remark",
  title:
    "Difference-Galois and parameterized differential-Galois reading: hypertranscendence of E_q, Gamma_q, and Li_{2,q}",
  interprets: "prop:q-difference-rational-obstruction-and-hypertranscendence",
  cites: ["hendriks-singer1999", "hardouin-singer2008"],
  uses: [
    "prop:binding-genfun-qdifference",
    "prop:q-difference-rational-obstruction-and-hypertranscendence",
  ],
  tags: ["mass-theory", "q-difference", "difference-galois", "hypertranscendence"],
});
