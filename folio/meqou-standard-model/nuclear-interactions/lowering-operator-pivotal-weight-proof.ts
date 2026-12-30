import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lowering-operator-pivotal-weight",
  of: "prop:lowering-operator-pivotal-weight",
  title: "Proof: The down-to-up operator has weight $q^{-2}$ on one leg, and $q^{-4}$ or $1$ on two",
  uses: ["prop:lowering-operator-pivotal-weight"],
  lean: { ref: "qou:QOU.Nuclear.NeutronTransitionLegs.lowering_operator_every_item" },
});
