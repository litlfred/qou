import { proof } from "../../schema/builders";

export default proof({
  label: "prf:depth-two-regulator-nonvanishing",
  title: "Proof of non-vanishing of the depth-two $q$-dilogarithm limit at non-real algebraic parameters",
  of: "prop:depth-two-regulator-nonvanishing",
  uses: ["prop:depth-two-regulator-nonvanishing", "thm:number-order-borel-rank"],
});
