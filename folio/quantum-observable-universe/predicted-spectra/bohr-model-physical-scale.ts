import { corollary } from "../../schema/builders";

/**
 * Hartree energy and Bohr radius from the Bohr scale balance under the two named
 * scale hypotheses 2mτ = ħ², κ = αħc. Owner card 2026-12-15, bean qou-ktne.
 */
export default corollary({
  label: "cor:bohr-model-physical-scale",
  title: "Hartree energy and Bohr radius under the scale hypotheses",
  lean: {
    ref: "qou:QOU.Observations.BohrModel.bohr_physical_reading",
    validation: "not_checked",
  },
  uses: ["prop:bohr-model-from-scale-balance", "conj:bohr-model-closure"],
  tags: ["hydrogen", "bohr-model", "bohr-radius", "hartree", "named-hypothesis"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Lean `QOU.Observations.BohrModel.bohr_physical_reading` with the hypotheses bundled as the structure `BohrScaleHypotheses` (fields `kinetic : 2 * mass * τ = hbar ^ 2`, `coulomb : κ = α * hbar * c`, `hbar_unit`). The hypotheses are items (ii) and (iii) of conj:bohr-model-closure (beans qou-5cni, qou-okca); no value is put in." },
  ],
});
