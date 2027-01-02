import { proof } from "../../schema/builders";

export default proof({
  label: "prf:depth-n-polylog-regulator-limit",
  renamedFrom: ["prf:depth-n-polylog-limit"],
  title: "Proof of the weight-$n$ $q$-polylogarithm limit and smoothness uniqueness of $D_n$",
  of: "prop:depth-n-polylog-regulator-limit",
  uses: ["prop:depth-n-polylog-regulator-limit"],
  cites: ["zagier1990", "hain1994"],
});
