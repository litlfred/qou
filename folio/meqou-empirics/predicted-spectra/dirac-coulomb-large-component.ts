import { proposition } from "../../schema/builders";

/**
 * Pauli elimination of the small component of the Dirac operator with mass and potential,
 * and the twice-expanded resolvent with exact remainder. Bean qou-ktne.
 */
export default proposition({
  label: "prop:dirac-coulomb-large-component",
  title: "The large-component equation of the Dirac operator with a mass and a potential",
  lean: {
    ref: "qou:QOU.Observations.DiracCoulombReduction.large_component_statement",
    validation: "not_checked",
  },
  uses: ["prop:dirac-square-spin-factor"],
  cites: ["dirac1928", "foldy-wouthuysen1950"],
  tags: ["dirac", "fine-structure", "relativistic-correction", "classical-recovery"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Lean `QOU.Observations.DiracCoulombReduction` (sorry-free): `large_component_equation`, `resolvent_two_terms`, bundled in `large_component_statement`. Holds in any algebra over a commutative ring; no value is put in." },
  ],
});
