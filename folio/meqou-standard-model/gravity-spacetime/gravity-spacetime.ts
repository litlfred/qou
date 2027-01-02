import { chapter, section } from "../../schema/builders";

/**
 * Chapter 12 — Gravity and Spacetime Emergence.
 *
 * What the paper proves about gravity is kinematic: the Fefferman lift
 * gives Lorentzian signature. The Einstein equation is postulated, no
 * field equation carries a coupling, and Newton's constant is not
 * derived (issue #10362). The chapter states that scope, poses the open
 * problem as conj:gravitational-coupling-fefferman, and records the
 * status of the candidate routes in rem:gravitational-coupling-routes.
 *
 * Sits at the end of Part II (Structural Mechanics).
 *
 * Phase 6 scaffold (2026-05-25): chapter directory + manifest exist but
 * blocks not yet migrated.
 */
export default chapter({
  title: "Gravity and Spacetime Emergence",
  label: "chap:gravity-spacetime-emergence",
  sections: [
    section({
      title: "Kinematics and positioning against canonical quantum-gravity programmes",
      label: "sec:gravity-spacetime-lqg-comparison",
      renamedFrom: ["sec:gravity-spacetime-intro"],
      blocks: [
        "gravity-spacetime-intro",
        "gravity-spacetime-chapter-thread",
        "lqg-entropy-qdim-partition-pole",
        "lqg-entropy-qdim-partition-pole-proof",
        "black-hole-seeds-little-red-dots",
        "sym2-adjoint-spin-two-gauge-not-lorentz",
      ],
    }),
    section({
      title: "Routes to a gravitational coupling",
      label: "sec:gravitational-coupling-routes",
      blocks: [
        "fibre-source-unconstrained",
        "fibre-source-unconstrained-proof",
        "gravitational-coupling-conjecture",
        "gravitational-coupling-routes",
        "gabriels-horn-differential-redshift",
        "gabriels-horn-differential-redshift-proof",
        "generic-gravity-planck-and-koszul-supertrace-pullback",
        "generic-gravity-planck-and-koszul-supertrace-pullback-proof",
        "outro-gravity-spacetime",
      ],
    }),
  ],
});
