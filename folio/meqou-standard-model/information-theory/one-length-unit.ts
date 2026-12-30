import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:one-length-unit",
  title: "With one mass there is one unit of length",
  lean: { ref: "qou:QOU.FluidDynamics.LengthDimensionalAnalysis.length_unit_every_item" },
  proofs: ["prf:one-length-unit"],
  uses: ["rem:bound-knot-gas-law-stiffness"],
  tags: ["dimensional-analysis", "compton-length", "units"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.LengthDimensionalAnalysis.length_unit_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21247." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `LengthDimensionalAnalysis` (`length_exponents_unique`, `length_with_energy`, `len_eq_unit_mul`)." },
  ],
});
