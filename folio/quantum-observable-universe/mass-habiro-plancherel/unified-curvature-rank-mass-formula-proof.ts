import { proof } from "../../schema/builders";

export default proof({
  label: "prf:unified-curvature-rank-mass-formula-sketch",
  sketch: true,
  of: "conj:unified-curvature-rank-mass-formula",
  renamedFrom: ["prf:unified-curvature-rank-mass-formula", "rem:unified-curvature-rank-mass-formula-sketch"],
  title: "Sketch towards the unified curvature-rank mass formula",
  uses: ["prop:curvature-rank-no-gb-stratification", "conj:unified-curvature-rank-mass-formula"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([rem:confinement-curvature-rank](#rem:confinement-curvature-rank))" },
  ],
});
