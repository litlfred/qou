import { chapter, section } from "../../schema/builders";

/**
 * Chapter 1: Overview — entry point for the interactive visualizer.
 *
 * Sections here correspond to the main visualization modes:
 * - Bring's surface (quaternionic spectral resolvents)
 * - Knot complements (SnapPea hyperbolic 3-manifolds)
 * - Double-slit interferometry (Rust/WASM SI-meter Bach 2013 & Golden-Julia engine)
 * - Evolving particle & vortex networks (symplectic N-body, Hecke reconnection & Huygens tautochrone)
 */
export default chapter({
  title: "Overview",
  label: "chap:viz-overview",
  sections: [
    section({
      title: "Introduction",
      label: "sec:viz-intro",
      blocks: [
        "viz-intro",
      ],
    }),
    section({
      title: "Bring's Surface",
      label: "sec:viz-brings",
      blocks: [
        "viz-brings-surface",
      ],
    }),
    section({
      title: "Knot Complements",
      label: "sec:viz-knots",
      blocks: [
        "viz-knot-complement",
      ],
    }),
    section({
      title: "Double-Slit Interferometry",
      label: "sec:viz-double-slit",
      blocks: [
        "viz-double-slit",
        "viz-double-slit-sim",
      ],
    }),
    section({
      title: "Evolving Particle and Vortex Networks",
      label: "sec:viz-particle-network",
      blocks: [
        "viz-particle-network",
        "viz-particle-network-sim",
      ],
    }),
    section({
      title: "Ring Mesh",
      label: "sec:viz-ring-mesh",
      blocks: [
        "ring-mesh-stepper-sim",
        "ring-mesh-slit-steps-figure",
      ],
    }),
  ],
});
