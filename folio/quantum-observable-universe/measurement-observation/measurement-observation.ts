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
 *
 * Part IV chapter (Dynamics, Information, and Emergence). Consolidates
 * ~200 blocks of measurement / decoherence / fibre-functor content
 * currently scattered across braids-and-knots, observations,
 * information-theory, and the surreal-number appendix.
 *
 * Phase 6 scaffold (2026-05-25): chapter directory + manifest exist but
 * blocks not yet migrated.
 */
export default chapter({
  title: "Measurement and Observation",
  label: "chap:measurement-observation",
  sections: [
    section({
      title: "Introduction",
      label: "sec:measurement-observation-intro",
      blocks: ["measurement-observation-intro"],
    }),
    section({
      title: "Bundle Structure and Observation",
      label: "sec:bundle-observation",
      blocks: [
        "bundle-observation-intro",
        "quarks-borromean-picture",
        "bundle-initial-conditions",
        "bundle-initial-conditions-remark",
        "observation-braid",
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
        "outro-measurement-observation",
      ],
    }),
  ],
});
