import { proposition } from "../../schema/builders";

/**
 * Bohr levels, radii, virial and Rydberg formula from the scale balance with the
 * full-twist coefficient. Owner card 2026-12-15, issue #14739, bean qou-ktne.
 */
export default proposition({
  label: "prop:bohr-model-from-scale-balance",
  title: "The Bohr model from the scale balance",
  lean: {
    ref: "qou:QOU.Observations.BohrModel.bohr_model_statement",
    validation: "not_checked",
  },
  proofs: ["prf:bohr-model-from-scale-balance"],
  uses: ["meqou-standard-model:prop:rydberg-content-ladder", "meqou-standard-model:prop:rydberg-scale-balance"],
  cites: ["bohr1913", "pauli1926"],
  tags: ["hydrogen", "bohr-model", "rydberg", "virial", "scale-balance", "classical-recovery"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Lean `QOU.Observations.BohrModel` (sorry-free, lean-direct exit 0): `bohr_level`, `bohr_level_cleared`, `bohr_level_ladder`, `bohr_radius_cleared`, `bohr_radius_scaling`, `bohr_virial`, `rydberg_formula_cleared`, bundled in `bohr_model_statement`. Owner card 2026-12-15; PR #14740; epic qou-ktne." },
  ],
});
