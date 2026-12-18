import { chapter, section } from "../../schema/builders";

/**
 * Chapter: Fluid Dynamics of the Brane.
 *
 * The brane of a quantum observable universe carries a natural fluid
 * dynamics whose viscosity, vortex spectrum, and turbulence structure
 * depend on the aether parameter q:
 * (1) the brane fluid, vortex spectrum, and q-deformed turbulence,
 * (2) conditional global regularity of the q-NS model for q > 1,
 * (3) the global surface Euler class NS(A) = e(ξ) on the spectral surface
 *     and open questions governing the q → 1⁺ degeneration.
 */
export default chapter({
  title: "Fluid Dynamics of the Brane",
  label: "chap:fluid-dynamics",
  sections: [
    section({
      title: "$q$-deformed hydrodynamics and simplicial quantum pressure",
      label: "sec:q-hydrodynamics",
      blocks: [
        "fluid-dynamics-intro",
        "brane-fluid",
        "madelung-fluid",
        "discrete-quantum-pressure",
        "discrete-quantum-pressure-madelung-factor",
        "quantum-volume",
        "quantum-volume-remark",
        "quantum-volume-interpretation",
        "quantum-pressure",
        "quantum-pressure-boundary-pairing",
        "quantum-pressure-remark",
        "quantum-pressure-interpretation",
        "reeb-pressure-braided-monodromy",
        "fusion-graph-reeb-laplacian",
        "kesten-fusion-gap",
        "tower-quantum-pressure",
        "aether-shunt-forced",
        "field-sum-quantum-pressure",
        "interacting-quantum-pressure",
        "group-like-quantum-stress",
        "group-like-quantum-stress-proof",
        "tower-quantum-pressure-pointer",
        "relational-quantum-pressure-gradient",
        "relational-quantum-pressure-gradient-proof",
        "equatorial-polar-kinetic-and-simplicial-hodge",
        "equatorial-polar-kinetic-and-simplicial-hodge-proof",
        "equatorial-polar-simplicial-hodge-trace-reading",
        "star-homogenized-one-cell-kinetic-binding",
        "equatorial-polar-kinetic-and-simplicial-hodge-benchmark",
        "half-twist-dihedral-framing-and-pion-sphere-ladder",
        "half-twist-dihedral-framing-and-pion-sphere-ladder-proof",
        "tfcg-half-twist-k2-pion-sphere-unification",
        "half-twist-dihedral-framing-and-pion-sphere-ladder-benchmark",
      ],
    }),

    section({
      title: "Madelung acoustic geometry and geodesic vortex phase flow",
      label: "sec:madelung-acoustic-geodesic-vortices",
      blocks: [
        "madelung-acoustic-geodesic-intro",
        "madelung-acoustic-metric",
        "madelung-divisor-topology",
        "geodesic-vortices",
        "hamilton-jacobi-phase",
      ],
    }),

    section({
      title: "The $q$-Navier--Stokes system and two-vortex scattering channels",
      label: "sec:q-navier-stokes-vortex-channels",
      blocks: [
        "q-navier-stokes-vortex-channels-intro",
        "q-navier-stokes",
        "q-navier-stokes-archimedean",
        "q-ns-properties",
        "two-vortex-channel-algebra",
        "two-vortex-channel-algebra-proof",
        "two-vortex-scattering-channels",
        "braid-fluid",
        "braid-fluid-table-data",
        "planck-reynolds",
      ],
    }),

    section({
      title: "Vortex spectrum and helicity",
      label: "sec:vortex-spectrum",
      blocks: [
        "vortex-spectrum-intro",
        "vortex-intensity-modes",
        "vortex-intensity-modes-table-data",
        "discrete-vortex-spectrum",
        "discrete-vortex-physical",
        "helicity-conservation",
        "helicity-physical",
        "vortex-reconnection",
      ],
    }),

    section({
      title: "Turbulence and acoustics",
      label: "sec:turbulence-acoustics",
      blocks: [
        "turbulence-acoustics-intro",
        "q-turbulence-spectrum",
        "q-turbulence-prediction",
        "berry-vortex-moduli",
        "kelvin-dispersion-derivation",
        "kelvin-dispersion-derivation-proof",
        "kelvin-dispersion-derivation-steps",
        "kelvin-classical-limit",
        "acoustic-horizon-conditions",
        "acoustic-horizon-thermodynamics",
        "acoustic-gravitational-emergence",
      ],
    }),

    section({
      title: "Global regularity for $q > 1$",
      label: "sec:q-ns-regularity",
      blocks: [
        "q-ns-regularity-intro",
        "q-ns-wellposedness",
        "q-ns-proof-strategy",
        "p1-spectral-sobolev",
        "quantum-peter-weyl",
        "quantum-peter-weyl-proof",
        "quantum-peter-weyl-casimir",
        "p1-spectral-sobolev-proof",
        "quantum-peter-weyl-interpretation",
        "p1-nonlinear-uniqueness",
        "q-ns-proof-details",
        "q-bkm-criterion",
        "q-bkm-criterion-interpretation",
      ],
    }),

    section({
      title: "Levi vorticity twist and NS-regular observability",
      label: "sec:ns-obstruction-statement",
      blocks: [
        "ns-obstruction-intro",
        "ns-regular-qou",
        "observability-in-fluid-context",
        "observability-independent-motivation",
        "observability-independent-motivation-table-data",
      ],
    }),

    section({
      title: "The $\\mathbb{G}_m$ differential bundle, surface Euler obstruction, and local-cohomology lifting",
      label: "sec:aether-line-bundle-ns-euler-class",
      blocks: [
        "aether-line-bundle-ns-euler-intro",
        "substrate-gm-torsion",
        "ns-obstruction",
        "ns-obstruction-spectral-gap",
        "ns-classical-formulation",
        "blowup-regularity-as-lifting",
        "blowup-local-cohomology-origin",
        "blowup-topological-selection",
      ],
    }),

    section({
      title: "Obstruction tower, Kummer specialisation, and Reeb--Beltrami flows",
      label: "sec:ns-obstruction-tower-mtc",
      blocks: [
        "intro-ns-obstruction-tower-mtc",
        "ns-obstruction-tower",
        "ns-obstruction-tower-summary",
        "ns-obstruction-computation",
        "ns-obstruction-computation-asymptotic",
        "ns-obstruction-computation-interpretation",
        "ns-kummer-specialisation",
        "ns-kummer-specialisation-consequence",
        "ns-singularity-descartes",
        "ns-singularity-descartes-proof",
        "ns-singularity-descartes-interpretation",
        "torus-ns-regular",
        "torus-ns-regular-table-data",
        "reeb-beltrami-regular-flow",
        "reeb-beltrami-regular-flow-proof",
        "reeb-beltrami-regular-flow-scope",
      ],
    }),

    section({
      title: "Observable modular tensor categories and non-symmetric braiding at roots of unity",
      label: "sec:observable-mtc-root-of-unity-braiding",
      blocks: [
        "observable-mtc-braiding-intro",
        "observable-mtc",
        "observable-mtc-remark",
        "observable-mtc-braiding",
        "bn-mtc-action",
        "bn-mtc-action-proof",
      ],
    }),

    section({
      title: "Unit layers, shell-tail collapse, Leray profiles, and critical-exponent universality",
      label: "sec:ns-approaches",
      blocks: [
        "ns-approaches-intro",
        "qns-unit-layers",
        "qns-shell-tail-collapse",
        "qns-shell-tail-collapse-proof",
        "qns-shell-tail-collapse-interpretation",
        "leray-profile-exclusions",
        "leray-profile-construction",
        "regularity-breakdown",
        "regularity-breakdown-table-data",
        "p2-critical-exponent",
        "ns-surreal-bound",
        "p4-universality",
        "p4-universality-argument",
        "p4-universality-interpretation",
      ],
    }),

    section({
      title: "Anti-parallel filament collision, Biot--Savart strain saturation, and contact cometric isotropy",
      label: "sec:vortex-collision-strain-contact-cometric",
      blocks: [
        "vortex-collision-strain-contact-intro",
        "p5-counterexample",
        "q-aubin-lions",
        "vorticity-lower-bound",
        "vorticity-lower-bound-argument",
        "root-of-unity-truncation",
        "root-of-unity-truncation-interpretation",
        "tv-rt-string-net-root-of-unity-only",
        "hyperbolic-overlap-saturation",
        "crow-approach-amplification",
        "q-ns-research-programme",
        "q-metric-contact-deformation",
        "unimodular-td-cometric-viscosity-reconciliation",
        "outro-fluid-dynamics",
      ],
    }),
  ],
});
