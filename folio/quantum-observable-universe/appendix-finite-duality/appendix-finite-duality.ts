import { chapter, section } from "../../schema/builders";

/**
 * Annex I: Finite Duality over Ordered Rings.
 *
 * Farkas' lemma, linear and semidefinite programming duality over ordered rings, Lagrangian duals, rounding and termination certificates (qou-mba8 split, owner card 2026-12-27).
 */
export default chapter({
  tabLabel: "I",
  title: "Finite Duality over Ordered Rings",
  label: "app:finite-duality",
  sections: [
    section({
      title: "Finite duality: Farkas' lemma, linear and semidefinite programs",
      label: "sec:mba-finite-duality",
      blocks: [
        "ordered-ring-farkas",
        "ordered-ring-farkas-proof",
        "lp-weak-duality-ordered-ring",
        "lp-weak-duality-ordered-ring-proof",
        "lp-strong-duality",
        "lp-strong-duality-proof",
        "lp-duality-ordered-ring",
        "lp-duality-ordered-ring-proof",
        "sdp-weak-duality",
        "sdp-weak-duality-proof",
        "lagrangian-dual-function",
        "lagrangian-dual-function-proof",
        "lagrangian-dual-ray-cells",
        "lagrangian-dual-ray-cells-proof",
        "relaxed-vertex-rounding",
        "relaxed-vertex-rounding-proof",
        "canonical-exact-penalty-and-resistance-sandwich",
        "canonical-exact-penalty-and-resistance-sandwich-proof",
        "cascade-termination-light-cone",
        "cascade-termination-light-cone-proof",
      ],
    }),
  ],
});
