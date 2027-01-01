import { proof } from "../../schema/builders";

export default proof({
  label: "prf:partition-content-zero-stratified-split",
  title: "Proof of prop:partition-content-zero-stratified-split",
  proves: "prop:partition-content-zero-stratified-split",
  uses: ["prop:partition-content-zero-stratified-split"],
  tags: ["partition", "cell-content", "stratified-functional", "transpose"],
});
