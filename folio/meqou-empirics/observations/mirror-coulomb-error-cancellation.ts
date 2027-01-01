import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mirror-coulomb-error-cancellation",
  title: "An undersized radius can hide a missing force in mirror nuclei",
  lean: { ref: "qou:QOU.EightfoldWay.binding_length_monotonicity_and_cde_cancellation_guard" },
  proofs: ["prf:mirror-coulomb-error-cancellation"],
  uses: ["conj:watson-fcc-thomson-blob-coulomb", "conj:fcc-discrete-poisson-coulomb"],
  tags: ["nuclear", "mirror-nuclei", "coulomb-energy", "charge-radius", "error-analysis"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 11). Section 1 of LightNucleusChargeRadiusShapeAndRProcessIsotopeSensitivity (qou-usft). Item 3 is the first part of classical_shape_factor_ordering_and_bozejko_speicher_obstruction. The Lean theorem also brackets a value required by 3He; that number is a measured input and is left out. Sorry-free." },
  ],
});
