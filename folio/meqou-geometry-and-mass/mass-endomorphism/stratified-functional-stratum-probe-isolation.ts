import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:stratified-functional-stratum-probe-isolation",
  renamedFrom: ["prop:mass-tower-coefficient-stratification", "conj:mass-tower-coefficient-stratification"],
  title: "Per-stratum probe elements isolating every coefficient of a stratified idempotent functional",
  lean: {
    ref: "qou:QOU.MassTheory.StratifiedMass.mass_tower_coefficient_stratification",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:stratified-functional-stratum-probe-isolation"],
  tags: ["orthogonal-idempotents", "stratified-functional", "stratum-probe"],
});
