import { proof } from "../../schema/builders";

export default proof({
  label: "prf:port-budget-neutral-nucleons",
  of: "prop:port-budget-neutral-nucleons",
  title: "Counting strands on a circle of seven nucleons",
  lean: { ref: "qou:QOU.Nuclear.NeutralBondBudget.card_occupied_le_three" },
  uses: ["prop:port-budget-neutral-nucleons"],
});
