import { proof } from "../../schema/builders";

export default proof({
  label: "prf:orthogonal-idempotent-stratified-functional",
  title: "Proof of prop:orthogonal-idempotent-stratified-functional",
  proves: "prop:orthogonal-idempotent-stratified-functional",
  uses: ["prop:orthogonal-idempotent-stratified-functional"],
  tags: ["orthogonal-idempotents", "stratified-functional", "coefficient-uniqueness"],
});
