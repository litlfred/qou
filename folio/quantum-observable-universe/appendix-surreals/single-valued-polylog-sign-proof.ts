import { proof } from "../../schema/builders";

export default proof({
  label: "prf:single-valued-polylog-sign",
  of: "prop:single-valued-polylog-sign",
  title: "Proof that the single-valued polylogarithm of even weight vanishes only on the real line",
  uses: ["prop:single-valued-polylog-sign"],
  cites: ["zagier1990"],
});
