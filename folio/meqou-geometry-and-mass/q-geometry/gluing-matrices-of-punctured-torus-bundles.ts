import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gluing-matrices-of-punctured-torus-bundles",
  title: "The gluing matrices of the punctured-torus bundles of $R^aL$",
  lean: { ref: "qou:QOU.Archimedean.RaLSymplectic.raClass_mem_blochGroup_all" },
  proofs: ["prf:gluing-matrices-of-punctured-torus-bundles"],
  uses: ["prop:gluing-equations-give-a-bloch-class"],
  cites: ["gueritaud2006", "futer-gueritaud-angled"],
  tags: ["gluing-equations", "bloch-group", "punctured-torus-bundle", "angle-structure"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 1). Lean, sorry-free: (a) `RaLSymplectic.ra_isSymm_all`, `raClass_mem_blochGroup_all` and `RaLDeterminant.abs_det_raB`; (b) `TetraplecticNahmQuadraticClassification.ra_nahm_integral_iff`; (c) `RaLAngleStructure.ra_angleStructure`, with integer angles in the unit pi/N. The written proofs are shorter than the Lean proofs and use the matrix A + B." },
  ],
});
