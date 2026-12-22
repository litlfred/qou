import { proposition } from "../../schema/builders";

/**
 * The order-1/c^2 Hamiltonian of the Dirac-Coulomb problem: kinetic, mass-velocity, Darwin and
 * spin-orbit terms, as an identity over a ring with k^2 = 0. Bean qou-ktne.
 */
export default proposition({
  label: "prop:dirac-coulomb-first-order",
  title: "The order-1/c² Hamiltonian: mass-velocity, Darwin and spin-orbit terms",
  lean: {
    ref: "qou:QOU.Observations.DiracCoulombReduction.first_order_hamiltonian",
    validation: "not_checked",
  },
  uses: ["prop:dirac-coulomb-large-component", "prop:dirac-square-spin-factor"],
  cites: ["foldy-wouthuysen1950", "dirac1928"],
  tags: ["dirac", "fine-structure", "relativistic-correction", "darwin-term", "spin-orbit", "classical-recovery"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Lean `QOU.Observations.DiracCoulombReduction.first_order_hamiltonian` (sorry-free), using `clifford_sandwich`, `darwin_double` and `QOU.Observations.TwistedCellDirac.dirac_sq_clifford`. The first-order truncation is the hypothesis k * k = 0 on a scalar, so no limit and no estimate is used." },
  ],
});
