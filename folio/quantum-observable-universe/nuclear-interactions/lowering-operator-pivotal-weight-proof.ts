import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lowering-operator-pivotal-weight",
  of: "prop:lowering-operator-pivotal-weight",
  title: "Proof: The $\\beta^-$ transition operator has weight $q^{-2}$ on one leg, and $q^{-4}$ or $1$ on two",
  uses: ["prop:lowering-operator-pivotal-weight"],
  lean: { ref: "qou:QOU.Nuclear.NeutronTransitionLegs.dual_both_legs" },
});
