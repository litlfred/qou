import { proof } from "../../schema/builders";

export default proof({
  label: "prf:stratified-functional-stratum-probe-isolation",
  title: "Proof of prop:stratified-functional-stratum-probe-isolation",
  proves: "prop:stratified-functional-stratum-probe-isolation",
  uses: ["prop:stratified-functional-stratum-probe-isolation"],
  tags: ["orthogonal-idempotents", "stratified-functional", "stratum-probe"],
});
