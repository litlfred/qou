import { proof } from "../../schema/builders";

export default proof({
  label: "prf:unified-curvature-rank-mass-formula",
  renamedFrom: ["prf:unified-curvature-rank-mass-formula-sketch", "rem:unified-curvature-rank-mass-formula-sketch"],
  title: "Proof that the curvature-rank mass is not the trace mass",
  uses: ["prop:unified-curvature-rank-mass-formula", "meqou-geometry-and-mass:prop:bmw-section-infinite-curvature-rank"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Lean: `lean/QOU/MassTheory/StratifiedMass.lean`. The former sketch quoted a share of the binding energy of helium-4 for the chirality part; that comparison is in rem:chirality-residue-mass-term-comparison and is not part of a proof." },
  ],
});
