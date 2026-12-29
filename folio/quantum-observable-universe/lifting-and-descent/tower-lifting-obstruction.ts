import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tower-lifting-obstruction",
  title: "Lifting through a tower and its obstructions",
  lean: { ref: "qou:QOU.LiftingDescent.TowerLifting.tower_lifting_obstruction", validation: "leanok" },
  proofs: ["prf:tower-lifting-obstruction"],
  uses: ["prop:yekutieli-lifting"],
  cites: ["yekutieli2010"],
  tags: ["obstruction", "lifting", "tower"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block (bean qou-dlx3). It replaces the equivalence in def:blowup-yekutieli, which treated kappa_n(v) as a function of v. The class `QOU.AlgebraicSubstrate.BlowupYekutieli` now has an instance under the hypothesis of item 2 (`blowupYekutieli_of_independent`)." },
  ],
});
