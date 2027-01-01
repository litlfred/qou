import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:orthogonal-idempotent-stratified-functional",
  title: "Stratified idempotent functionals are distinct from linear traces and uniquely fix their stratum coefficients",
  lean: {
    ref: "qou:QOU.MassTheory.StratifiedMass.stratified_mass",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:orthogonal-idempotent-stratified-functional"],
  tags: ["orthogonal-idempotents", "stratified-functional", "coefficient-uniqueness"],
});
