import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:folded-density-radius-law",
  title: "A core folded with one profile obeys a radius law in $A^{-2/3}$",
  lean: { ref: "qou:QOU.Nuclear.FoldedSecondMoment.folded_density_radius_law" },
  proofs: ["prf:folded-density-radius-law"],
  tags: ["nuclear-binding", "coulomb", "nuclear-radius"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Beans qou-h1e0 and qou-djv9. Lean, sorry-free, over an integral domain of characteristic zero; a density enters only through an additive expectation on a commutative ring of observables, so the discrete and the continuous case are one statement. (a) is `fold_sq` and `radius_sq_sub_core` (any commutative ring), (b) `lawH_of_fold`, (c) `agree_once`. The bundle is `folded_density_radius_law`. The older `OneRadiusLawMoments` assumes that the moments add; here it is proved." },
  ],
});
