import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:one-length-unit",
  title: "With one mass there is one unit of length",
  lean: { ref: "qou:QOU.FluidDynamics.LengthDimensionalAnalysis.length_exponents_unique" },
  proofs: ["prf:one-length-unit"],
  uses: ["rem:bound-knot-gas-law-stiffness"],
  tags: ["dimensional-analysis", "compton-length", "units"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `LengthDimensionalAnalysis` (`length_exponents_unique`, `length_with_energy`, `len_eq_unit_mul`)." },
  ],
});
