import { proof } from "../../schema/builders";

export default proof({
  label: "prf:single-valued-polylog-zeros",
  renamedFrom: ["prf:single-valued-polylog-sign"],
  title: "Proof of the sign law and zero locus for single-valued polylogarithms",
  of: "prop:single-valued-polylog-zeros",
  uses: ["prop:single-valued-polylog-zeros"],
  cites: ["zagier1990"],
});
