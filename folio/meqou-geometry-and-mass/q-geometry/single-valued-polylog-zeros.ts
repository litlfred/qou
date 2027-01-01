import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:single-valued-polylog-zeros",
  renamedFrom: ["prop:single-valued-polylog-sign"],
  title: "Sign law and zero locus of Zagier's single-valued polylogarithm $D_m$",
  lean: { ref: "qou:Polylog.polylog_sign", validation: "leanok" },
  proofs: ["prf:single-valued-polylog-zeros"],
  uses: [],
  cites: ["zagier1990"],
  tags: ["polylogarithm", "bloch-wigner", "regulator", "roots-of-unity"],
});
