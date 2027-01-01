import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mass-tower-coefficient-stratification",
  renamedFrom: ["conj:mass-tower-coefficient-stratification"],
  proofs: ["prf:mass-tower-coefficient-stratification"],
  title: "Each mass-tower coefficient is read off on its own stratum, and every value occurs",
  lean: {
    ref: "qou:QOU.MassTheory.StratifiedMass.mass_tower_coefficient_stratification",
    validation: "leanok",
  },
  uses: [
    "meqou-geometry-and-mass:prop:stratified-functional-stratum-probe-isolation", "prop:unified-curvature-rank-mass-formula",
    "prop:plancherel-weight-boundedness",
  ],
  tags: [
    "mass-tower",
    "bethe-weizsacker",
    "alpha-k",
    "wedderburn",
    "stratification",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Replaces the conjecture that every prefactor alpha_k is the Plancherel-weighted projection onto its stratum and is thereby forced (beans qou-skf0, qou-g1do). The curvature-rank mass fixes its coefficients, so each one belongs to one stratum (item 1). It does not force their values: every sequence occurs (item 2). The former Lean theorem said only that seven named terms were assigned a depth of at most 4; it is retired to fsh-guts. No computed value changes." },
  ],
});
