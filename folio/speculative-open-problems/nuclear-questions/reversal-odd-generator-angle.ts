import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:reversal-odd-generator-angle",
  title: "A reversal-odd generator with rational coefficients turns by a rational multiple of $\\sqrt{[3]_q}$",
  lean: { ref: "qou:QOU.QBeta.EigenphaseReversalOdd.reversal_odd_angle_zero" },
  uses: ["prop:three-strands-turn-by-every-angle", "meqou-foundations:def:hecke-normal-form"],
  proofs: ["prf:reversal-odd-generator-angle"],
  tracking: ["qou-pdix"],
  tags: ["q-beta", "eigenphase", "hecke-algebra", "commutator"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, `QOU/Nuclear/EigenphaseReversalOdd.lean`: `reversal_mul`, `reversal_odd_iff`, `rho_reversal_odd_sq`, `three_not_square_ratio`, `reversal_odd_angle_zero`, `rho_unit_turn_sq`. Bean qou-pdix stays open. Audit docs/audits/2027-01-02-eigenphase-angle-hund-port-budget.md." },
  ],
});
