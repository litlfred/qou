import { proposition } from "../../schema/builders";

/**
 * Aharonov-Bohm: with a U(1) twist on edges, the phase difference of two slit paths is the
 * holonomy of the loop they bound; it is gauge invariant and is not fixed by curvature when the
 * loop bounds no face. Owner card 2026-12-15 "All of these, one at a time" (twisted Dirac
 * operator, group 2; Dirac-twist audit item 9).
 */
export default proposition({
  label: "prop:double-slit-aharonov-bohm",
  title: "The phase difference of two paths is a holonomy",
  lean: {
    ref: "qou:QOU.Observations.AharonovBohmHolonomy.aharonov_bohm_statement",
    validation: "not_checked",
  },
  uses: ["def:double-slit-q-phase", "prop:twisted-plaquette-curvature"],
  cites: ["aharonov-bohm1959", "ehrenberg-siday1949"],
  tags: ["double-slit", "aharonov-bohm", "holonomy", "gauge-invariance", "u1-twist"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Lean `QOU.Observations.AharonovBohmHolonomy` (sorry-free, over any commutative group): `transport_gauge`, `phase_difference_gauge_invariant`, `square_holonomy`, bundled in `aharonov_bohm_statement`. The phases sit on edges of the complex the particle moves on, never on strands (ruling 2026-11-22)." },
  ],
});
