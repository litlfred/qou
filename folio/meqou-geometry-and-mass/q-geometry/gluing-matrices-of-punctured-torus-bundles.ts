import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gluing-matrices-of-punctured-torus-bundles",
  title: "The gluing matrices of the punctured-torus bundles of $R^aL$",
  lean: { ref: "qou:QOU.Archimedean.PuncturedTorusBundleClass.two_smul_mem_blochGroup" },
  proofs: ["prf:gluing-matrices-of-punctured-torus-bundles"],
  uses: ["prop:gluing-equations-give-a-bloch-class"],
  cites: ["gueritaud2006", "futer-gueritaud-angled"],
  tags: ["gluing-equations", "bloch-group", "punctured-torus-bundle", "angle-structure"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 1). Lean, sorry-free: (a) `RaLSymplectic.ra_isSymm_all`, `raClass_mem_blochGroup_all` and `RaLDeterminant.abs_det_raB`; (b) `TetraplecticNahmQuadraticClassification.ra_nahm_integral_iff`; (c) `RaLAngleStructure.ra_angleStructure`, with integer angles in the unit pi/N. The written proofs are shorter than the Lean proofs and use the matrix A + B." },
    { kind: "status", date: "2027-01-01", body: "Part (d) added (owner card 2027-01-01, \"One general section, plus two fixes\"). Lean: `PuncturedTorusBundleClass.two_smul_mem_blochGroup`, for a = n + 2, n ≥ 0, over any nontrivial commutative ring. It is now the block's `lean.ref`; (a) is `RaLSymplectic.raClass_mem_blochGroup_all`. That the factor 2 is needed for a = 4 over the rationals is `PuncturedTorusBundleSharp.exists_not_mem_blochGroup`; an independent review found this counterexample." },
  ],
});
