import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:port-budget-neutral-nucleons",
  title: "Neutral nucleons alone allow six bonds",
  lean: { ref: "qou:QOU.Nuclear.PortBudgetReading.six_bonds_with_neutral_nucleons" },
  uses: [],
  proofs: ["prf:port-budget-neutral-nucleons"],
  tracking: ["qou-6ldx"],
  tags: ["nuclear-binding", "colour-neutrality"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, `QOU/Nuclear/PortBudgetReading.lean`. With `NeutralBondBudget.card_occupied_le_three` it shows that the budget three rests on reading each bond as neutral on its own. Bean qou-6ldx. Audit docs/audits/2027-01-02-eigenphase-angle-hund-port-budget.md." },
  ],
});
