import { chapter, section } from "../../schema/builders";

/**
 * Chapter: Mechanics of the Aether. Closes Volume I, Mechanics.
 *
 * Owner 2026-12-18: emergence pullback, "a mix of A and B ... current sections
 * are not optimized" (17:46Z); plan approved "agreed. go" (20:41Z). Blocks of
 * the emergence chapters that cite nothing in Volumes II or III move here,
 * regrouped by topic. Labels are unchanged, so every uses[] edge is kept.
 * This PR: sections 1 (quantum pressure) and 2 (q-Navier--Stokes and vortices).
 */
export default chapter({
  title: "Mechanics of the Aether",
  label: "chap:mechanics-of-the-aether",
  sections: [
    section({
      title: "Quantum pressure",
      label: "sec:aether-quantum-pressure",
      blocks: [
        "aether-pressure-intro",
        "quantum-volume",
        "quantum-pressure",
        "quantum-pressure-remark",
        "quantum-pressure-interpretation",
        "quantum-volume-remark",
        "discrete-quantum-pressure",
        "group-like-quantum-stress",
        "group-like-quantum-stress-proof",
        "tower-quantum-pressure",
        "discrete-quantum-pressure-madelung-factor",
        "quantum-pressure-boundary-pairing",
        "relational-quantum-pressure-gradient",
        "relational-quantum-pressure-gradient-proof",
        "aether-shunt-forced",
        "field-sum-quantum-pressure",
        "interacting-quantum-pressure",
        "tower-quantum-pressure-pointer",
        "reeb-pressure-braided-monodromy",
        "fusion-graph-reeb-laplacian",
      ],
    }),
    section({
      title: "q-Navier--Stokes and vortices",
      label: "sec:aether-q-navier-stokes",
      blocks: [
        "aether-qns-intro",
        "madelung-fluid",
        "q-navier-stokes",
        "q-ns-properties",
        "q-navier-stokes-archimedean",
        "braid-fluid",
        "braid-fluid-table-data",
        "two-vortex-channel-algebra",
        "two-vortex-channel-algebra-proof",
        "kelvin-dispersion-derivation",
        "kelvin-dispersion-derivation-proof",
        "kelvin-dispersion-derivation-steps",
        "kelvin-classical-limit",
        "helicity-conservation",
        "madelung-acoustic-metric",
        "geodesic-vortices",
        "hamilton-jacobi-phase",
        "madelung-divisor-topology",
        "qns-unit-layers",
        "qns-shell-tail-collapse",
        "qns-shell-tail-collapse-proof",
        "qns-shell-tail-collapse-interpretation",
        "leray-profile-exclusions",
        "leray-profile-construction",
      ],
    }),
  ],
});
