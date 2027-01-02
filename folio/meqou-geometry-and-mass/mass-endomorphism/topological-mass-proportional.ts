import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:topological-mass-proportional",
  title: "Exact splitting for every cycle forces proportional pieces",
  uses: [
    "prop:topological-mass-upper-bound",
  ],
  lean: { ref: "qou:QOU.Torsion.MassEqualityRigidity.mass_equality_rigidity" },
  tags: ["mass", "topological-decomposition"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New proposition (bean tmvac). QOU.Torsion.mass_decomposition_eq_iff treats one cycle; this treats all combinations of two cycles. Lean works over a commutative ring with any absolute value in an ordered additive group.", see: "docs/audits/2026-12-27-topological-mass-equality.md" },
  ],
});
