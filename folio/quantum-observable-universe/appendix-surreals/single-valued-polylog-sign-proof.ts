import { proof } from "../../schema/builders";

export default proof({
  label: "prf:single-valued-polylog-sign",
  of: "prop:single-valued-polylog-sign",
  title: "Proof of where the single-valued polylogarithm vanishes",
  uses: ["prop:single-valued-polylog-sign"],
  cites: ["zagier1990"],
});
