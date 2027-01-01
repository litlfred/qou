import { chapter, section } from "../../schema/builders";

/**
 * Chapter 20 — Measurement and Observation.
 *
 * Quantum measurement is realised in the QOU framework as the
 * fibre-functor $\tau$ extracting a complex vector space from the
 * categorical state. Measurement, decoherence, and the projective
 * collapse postulate are all consequences of how $\tau$ interacts
 * with the rigid-braided substrate; the chapter develops these as
 * categorical statements rather than additional postulates.
 */
export default chapter({
  title: "Measurement and Observation",
  label: "chap:measurement-observation",
  sections: [
    section({
      title: "State-bundle initial conditions and projective observation",
      label: "sec:bundle-observation",
      renamedFrom: ["sec:measurement-observation-intro"],
      blocks: [
        "measurement-observation-intro",
        "measurement-observation-chapter-thread",
        "bundle-observation-intro",
        "quarks-borromean-picture",
        "bundle-initial-conditions",
        "bundle-initial-conditions-remark",
        "observation-braid",
        "double-slit-q-phase",
        "curved-hodge-dirac-square",
        "twisted-plaquette-curvature",
        "double-slit-aharonov-bohm",
        "crystal-photon-collision-invariant",
        "crystal-photon-collision-invariant-proof",
        "ghz-peres-mermin-and-su2-braid",
        "ghz-peres-mermin-and-su2-braid-proof",
        "ghz-peres-mermin-and-su2-braid-comparison",
      ],
    }),
    section({
      title: "Intention and the Energetic Cost of Observation",
      label: "sec:observation-intention",
      blocks: [
        "observation-intention-intro",
        "observation-intent-energy",
        "observation-braid-not-predetermined",
        "sorting-color-energy-gap",
        "sorting-color-energy",
        "sorting-color-energy-table-data",
        "sorting-color-energy-proof",
        "bundle-isotopy-equivalence",
        "bundle-isotopy-equivalence-remark",
        "torsion-knot-flow",
        "torsion-knot-flow-remark",
        "bundle-category",
        "adiabatic-boundary-observational-uncertainty",
        "adiabatic-boundary-observational-uncertainty-proof",
      ],
    }),
    section({
      title: "The cell expansion of an observable",
      label: "sec:cell-expansion",
      blocks: [
        "cell-expansion-intro",
        "cell-term",
        "cell-expansion-exhaustive",
        "cell-expansion-exhaustive-proof",
        "cell-expansion-connected",
        "cell-expansion-connected-proof",
        "cell-expansion-catalogue",
        "outro-measurement-observation",
      ],
    }),
  ],
});
