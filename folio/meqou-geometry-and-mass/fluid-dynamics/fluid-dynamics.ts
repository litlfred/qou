import { chapter, section } from "../../schema/builders";

/**
 * Chapter: Fluid Dynamics of the Brane.
 *
 * The brane of a quantum observable universe carries a natural fluid
 * dynamics whose viscosity, vortex spectrum, and turbulence structure
 * depend on the aether deformation parameter q:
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
        "fluid-dynamics-chapter-thread",
        "brane-fluid",
        "quantum-volume-interpretation",
        "brane-tower-q-laplacian-decay",
        "brane-tower-q-laplacian-decay-proof",
        "bring-enstrophy-gap",
        "bring-enstrophy-gap-proof",
      ],
    }),


    section({
      title: "The $q$-Navier--Stokes system and two-vortex scattering channels",
      label: "sec:q-navier-stokes-vortex-channels",
      blocks: [
        "madelung-acoustic-geodesic-intro",
        "q-navier-stokes-vortex-channels-intro",
        "planck-reynolds",
      ],
    }),

    section({
      title: "Energy budgets and triads on $\\mathcal{O}_q(\\mathrm{SU}(2))$",
      label: "sec:qsu2-energy-budgets",
      blocks: [
        "qsu2-energy-budgets-intro",
        "twisted-transport-energy-budget",
        "twisted-transport-energy-budget-proof",
        "haar-energy-budget-q-laplacian",
        "haar-energy-budget-q-laplacian-proof",
        "weight-block-ladder-q-laplacian",
        "weight-block-ladder-q-laplacian-proof",
        "oq-su2-q-laplacian-eigenbasis",
        "oq-su2-q-laplacian-eigenbasis-proof",
        "triad-weight-selection-twisted-skew",
        "triad-weight-selection-twisted-skew-proof",
        "derivation-transport-triad-conservation",
        "derivation-transport-triad-conservation-proof",
        "skew-symmetrised-advection",
        "skew-symmetrised-advection-proof",
      ],
    }),

    section({
      title: "Little $q$-Legendre modes: which triads couple, and how far",
      label: "sec:q-legendre-triads",
      blocks: [
        "q-legendre-triads-intro",
        "little-q-legendre-norm-recurrence",
        "little-q-legendre-norm-recurrence-proof",
        "triad-coupling-spectral-sign-law",
        "triad-coupling-spectral-sign-law-proof",
        "raising-coupling-range-near-one",
        "raising-coupling-range-near-one-proof",
        "one-link-transfer-dissipation-scales",
        "one-link-transfer-dissipation-scales-proof",
        "forward-chain-cut-flux",
        "forward-chain-cut-flux-proof",
      ],
    }),

    section({
      title: "Vortex spectrum and helicity",
      label: "sec:vortex-spectrum",
      blocks: [
        "vortex-spectrum-intro",
        "vortex-intensity-modes",
        "vortex-intensity-modes-table-data",
        "vortex-q-rotor",
        "discrete-vortex-spectrum",
        "discrete-vortex-spectrum-proof",
        "discrete-vortex-physical",
        "helicity-physical",
        "helicity-asymptotic-linking",
        "helicity-asymptotic-linking-proof",
        "helicity-asymptotic-linking-scope",
        "gauss-linking-integral",
        "gauss-linking-integral-proof",
        "arnold-sphere-asymptotic-linking",
        "arnold-sphere-asymptotic-linking-proof",
        "trefoil-vortex-chirality-flip",
        "vortex-reconnection",
      ],
    }),

    section({
      title: "Turbulence and the $q$-cascade",
      label: "sec:turbulence-acoustics",
      blocks: [
        "turbulence-acoustics-intro",
        "q-turbulence-spectrum",
        "q-turbulence-prediction",
        "berry-vortex-moduli",
      ],
    }),



    section({
      title: "The $\\mathbb{G}_m$ differential bundle, surface Euler obstruction, and local-cohomology lifting",
      label: "sec:aether-line-bundle-ns-euler-class",
      blocks: [
        "aether-line-bundle-ns-euler-class-intro",
        "ns-obstruction-spectral-gap",
        "blowup-topological-selection",
      ],
    }),


    section({
      title: "Observable modular tensor categories and non-symmetric braiding at roots of unity",
      label: "sec:observable-mtc-root-of-unity-braiding",
      blocks: [
        "intro-ns-obstruction-tower-mtc",
        "observable-mtc-braiding-intro",
        "observable-mtc",
        "observable-mtc-modular",
        "observable-mtc-modular-proof",
        "observable-mtc-verlinde",
        "observable-mtc-verlinde-proof",
        "truncated-category-every-root",
        "truncated-category-every-root-proof",
        "tilting-modules-tensor-powers",
        "tilting-modules-tensor-powers-proof",
        "observable-mtc-remark",
        "observable-mtc-braiding",
        "bn-mtc-action",
        "bn-mtc-action-proof",
      ],
    }),

    section({
      title: "Regularity breakdown and critical-exponent universality",
      label: "sec:ns-approaches",
      blocks: [
        "ns-approaches-intro",
        "regularity-breakdown",
        "regularity-breakdown-table-data",
        "p2-critical-exponent",
        "cascade-enstrophy-exponent",
        "cascade-enstrophy-exponent-proof",
        "ns-surreal-bound",
        "enstrophy-band-and-tail",
        "enstrophy-band-and-tail-proof",
        "enstrophy-near-one-finite-or-infinite",
        "enstrophy-near-one-finite-or-infinite-proof",
        "enstrophy-step-bounds",
        "enstrophy-step-bounds-proof",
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
        "rough-shear-flow",
        "rough-shear-flow-proof",
        "vorticity-lower-bound",
        "vorticity-lower-bound-argument",
        "straight-vortex-pair",
        "straight-vortex-pair-proof",
        "root-of-unity-truncation",
        "root-of-unity-truncation-fluid-reading",
        "root-of-unity-truncation-interpretation",
        "six-j-hyperbolic-asymptotics-real-q",
        "six-j-volume-root-of-unity",
        "tv-rt-string-net-root-of-unity-only",
        "quantum-integers-vanish-only-at-roots-of-unity",
        "quantum-integers-vanish-only-at-roots-of-unity-proof",
        "hyperbolic-overlap-saturation",
        "pair-approach-riccati-law",
        "pair-approach-riccati-law-proof",
        "viscous-core-overlap-before-collision",
        "viscous-core-overlap-before-collision-proof",
        "crow-approach-amplification",
        "q-ns-research-programme",
        "q-metric-contact-deformation",
        "outro-fluid-dynamics",
      ],
    }),

    // ── Divided-power calculus, Lawvere--Eudoxus cuts, hyperreals, and transseries (qou-axp1 Tranche A10) ──
    section({
      title: "Divided-power calculus, Lawvere--Eudoxus cuts, hyperreals, and transseries",
      label: "sec:divided-power-borel-cuts-and-transseries",
      blocks: [
        "divided-power-borel-cuts-intro",
        "dp-exponential-and-logarithm",
        "dp-exponential-and-logarithm-proof",
        "dp-generating-functions-and-cumulants",
        "dp-generating-functions-and-cumulants-proof",
        "dp-formal-borel-transform",
        "dp-formal-borel-transform-proof",
        "dp-cluster-and-recurrence-bridges",
        "dp-cluster-and-recurrence-bridges-proof",
        "stern-brocot-located-cuts",
        "stern-brocot-located-cuts-proof",
        "homogeneous-eudoxus-lawvere-cuts",
        "homogeneous-eudoxus-lawvere-cuts-proof",
        "hyperreal-standard-part-transfer",
        "hyperreal-standard-part-transfer-proof",
        "surreal-infinitesimal-power-series",
        "surreal-infinitesimal-power-series-proof",
        "transseries-instanton-dominance",
        "transseries-instanton-dominance-proof",
        "transseries-leading-sign-rule",
        "transseries-leading-sign-rule-proof",
      ],
    }),
  ],
});
