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
        "intro-gravity-spacetime-lqg-comparison",
        "lqg-adm-ashtekar-comparison",
        "lqg-quantum-group-hyperbolic-observables-prior-art",
        "q-holography-two-regime-prior-art",
        "lqg-entropy-qdim-partition-pole",
        "sym2-adjoint-spin-two-gauge-not-lorentz",
        "cr-structure-lorentzian-lift",
      ],
    }),
    section({
      title: "Routes to a gravitational coupling",
      label: "sec:gravitational-coupling-routes",
      blocks: [
        "gravitational-coupling-routes-intro",
        "gravitational-coupling-conjecture",
        "gravitational-coupling-routes",
        "gravitational-coupling-scale",
        "gravitational-coupling-scale-proof",
        "scalar-curvature-coupling-no-source",
        "scalar-curvature-coupling-no-source-proof",
        "gabriels-horn-differential-redshift",
        "gabriels-horn-differential-redshift-proof",
        "generic-gravity-planck-and-koszul-supertrace-pullback",
        "generic-gravity-planck-and-koszul-supertrace-pullback-proof",
        "f26-dynamical-transmutation-and-bring-a4star-obstructions",
        "f26-dynamical-transmutation-and-bring-a4star-obstructions-proof",
        "outro-gravity-spacetime",
      ],
    }),
  ],
});
