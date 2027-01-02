import { chapter, section } from "../../schema/builders";

/**
 * Chapter 21: Information-Theoretic Perspectives.
 *
 * Organized into three parts plus terminal EGA/SGA commentary:
 * (I) the five-section Gödel--Lawvere--Turing--Hochschild deductive spine
 *     (causal acyclicity and graded Gödel completeness, discrete Reeb clock
 *     and Planck bandwidth, Toffoli cone stability and contact Reeb Turing
 *     completeness, Wedderburn block rigidity and root-of-unity quantum
 *     universality, and skein trace complexity with the Hochschild cocenter
 *     and transseries obstruction hierarchy);
 * (II) $q$-heat-kernel spectral analysis, thermodynamic quantum entropy and
 *      Landauer--KMS passivity, braid-partition ideal gases, and phase
 *      transitions;
 * (III) information-geometric couplings, optical channels, and horizon/aeon
 *       conformal cyclic boundaries, followed by terminal Notes et remarques.
 */
export default chapter({
  title: "Information-Theoretic Perspectives",
  label: "chap:info-theory",
  sections: [
    // ── Part I: Gödel–Lawvere–Turing–Hochschild Deductive Spine ──────────
    section({
      title: "Causal acyclicity and the observer",
      label: "sec:causal-acyclicity-lawvere-graded-completeness",
      renamedFrom: ["sec:incompleteness-horizon"],
      blocks: [
        "information-theory-intro",
        "information-theory-chapter-thread",
        "incompleteness-horizon-intro",
        "computational-spacetime-observer",
      ],
    }),
    section({
      title: "Toffoli cone stability",
      label: "sec:toffoli-reversible-automata-reeb-turing",
      renamedFrom: ["sec:planck-scale-computation"],
      blocks: [
        "planck-scale-computation-intro",
        "planck-scale-computation",
        "photonic-hall",
        "local-substrate-q",
        "local-substrate-q-proof",
        "toffoli-transfer-matrix-interpretation",
        "toffoli-q-and",
        "toffoli-lp-stability-table2-data",
        "toffoli-lp-stability-spectrum",
      ],
    }),
    section({
      title: "The $q$-Game of Life and root-of-unity universality",
      label: "sec:quantum-universality-roots-of-unity",
      renamedFrom: ["sec:toffoli-automata-reeb-turing-universality"],
      blocks: [
        "toffoli-automata-reeb-turing-intro",
        "q-game-of-life-aether-reading",
        "q-game-of-life-interpretation",
        "substrate-computation",
        "reeb-turing-completeness",
      ],
    }),
    section({
      title: "Skein trace complexity and the computational horizon",
      label: "sec:skein-complexity-cocenter-obstruction-hierarchy",
      renamedFrom: ["sec:skein-trace-bandwidth-rigidity"],
      blocks: [
        "skein-trace-bandwidth-intro",
        "p-bandwidth-nuclear-presentation",
        "incompleteness-horizon",
      ],
    }),

    // ── Part II: Statistical Mechanics, KMS/Landauer Duality & Phases ────
    section({
      title: "Thermodynamic quantum entropy and Landauer--KMS passivity",
      label: "sec:stat-mech",
      blocks: [
        "stat-mech-intro",
        "landauer-kms-duality-and-tier1-refutation",
      ],
    }),
    section({
      title: "Braid-partition ideal gas law and atomic partition sums",
      label: "sec:quantum-ideal-gas-partition-thermodynamics",
      blocks: [
        "quantum-ideal-gas-partition-intro",
        "quantum-ideal-gas-law",
        "quantum-ideal-gas-law-proof",
        "quantum-ideal-gas-law-interpretation",
        "site-count-power-law",
        "site-count-power-law-proof",
        "bound-knot-gas-law-stiffness",
        "bound-state-needs-negative-weight",
        "bound-state-needs-negative-weight-proof",
        "one-length-unit",
        "one-length-unit-proof",
        "reeb-lattice-symbol",
        "reeb-lattice-symbol-proof",
        "quantum-ideal-gas-law-interpretation-table-data",
        "gas-constant-derivation",
        "hydrogen-partition-function",
      ],
    }),
    section({
      title: "Phase Transitions and Sublimation",
      label: "sec:phase-transitions",
      blocks: [
        "phase-transitions-intro",
        "phase-transition-boundary",
        "phase-transition-split-channels",
        "noble-gas-characterization",
        "composite-crossing-parity",
        "composite-crossing-parity-proof",
        "composite-crossing-parity-reading",
        "composite-crossing-sublimation-criteria",
        "phase-transition-interpretation",
        "crossing-parity-test",
        "crossing-parity-test-table-data",
        "van-der-waals-hopf-channel",
        "van-der-waals-hopf-channel-remark",
        "hopf-link-symmetric-decomposition",
        "hopf-link-symmetric-decomposition-proof",
        "hopf-link-symmetric-decomposition-van-der-waals-reading",
        "vdw-pskew-isolation",
        "vdw-pskew-isolation-proof",
        "vdw-pskew-isolation-interpretation",
        "molecular-hbond-phase-transition",
      ],
    }),

    // ── Part III: Information-Geometric, Optical, and Horizon Clusters ───
    section({
      title: "Reeb Julia sets and the Planck step",
      label: "sec:golden-julia-dynamics",
      blocks: [
        "golden-julia-dynamics-intro",
        "golden-ratio-degeneration",
        "julia-set-reeb",
        "jet-planck-steps",
        "jet-planck-steps-table1-data",
        "jet-planck-steps-table2-data",
      ],
    }),
    section({
      title: "Legendre mass--energy equivalence",
      label: "sec:speed-of-light",
      blocks: [
        "speed-of-light-intro",
        "braid-inertial-mass",
        "braid-inertial-mass-routes",
        "braid-rest-energy",
        "braid-rest-energy-proof",
        "mass-energy-equivalence-proof",
        "mass-energy-equivalence-interpretation",
        "mass-energy-electron-check",
        "mass-energy-pair-creation",
      ],
    }),
    section({
      title: "Information-geometric gravitational coupling and Reeb Julia Hausdorff dimension",
      label: "sec:info-gravitational-constant-julia-hausdorff",
      renamedFrom: ["sec:info-emergent-gravity"],
      blocks: [
        "emergent-gravity-info",
        "info-gravitational-julia-hausdorff-intro",
        "gravitational-constant-properties",
        "gravity-spectral-prefactor",
        "gravity-spectral-prefactor-proof",
        "g-q-closed-form",
        "julia-hausdorff-dimension-prediction",
        "hausdorff-dimension-classical-comparison",
        "spacetime-length-distance-layers",
      ],
    }),
    section({
      title: "Optical Fibres and 1D Quantum Channels",
      label: "sec:optical-fibre-1d-qou",
      blocks: [
        "optical-fibre-intro",
        "photon-propagation-1d",
        "dsr-planck-scale-phenomenology",
        "dispersion-suppression-scale",
        "regime-table",
      ],
    }),
    section({
      title: "Jet horizons and aeon adjacency",
      label: "sec:horizons-aeons",
      blocks: [
        "horizons-aeons-intro",
        "big-bang-info",
        "jet-horizon-remark",
        "big-bang-state-remark",
        "big-bang-state-jet-horizon",
        "cmb-boundary-datum",
        "cmb-photon-color-content",
        "hawking-radiation",
        "observable-subcategory-remark",
        "aeon",
        "aeon-remark",
        "aeon-boundary",
        "aeon-adjacency",
        "aeon-adjacency-remark",
        "observable-beable-correspondence",
      ],
    }),
    section({
      title: "Horizon functors and conformal cyclic boundaries",
      label: "sec:horizon-functors-graded-completeness-ccc",
      blocks: [
        "horizon-functors-graded-completeness-intro",
        "horizon-functor",
        "horizon-functor-remark",
        "cmb-functor",
        "jet-tower-figure",
        "jet-tower-sim",
        "aeon-boundary-generates-chart",
        "horizon-conformal-invariance",
        "horizon-conformal-invariance-proof",
        "horizon-conformal-invariance-interpretation",
        "qou-is-ccc",
        "qou-is-ccc-proof",
        "aeon-boundary-inheritance",
        "aeon-boundary-inheritance-proof",
        "penrose-ccc",
        "penrose-ccc-table-data",
        "schwinger-measure-unit",
        "schwinger-measure-unit-canonicity",
      ],
    }),
    section({
      title: "Swampland correspondences and alternative Euler-characteristic geometries",
      label: "sec:swampland-connections",
      renamedFrom: ["sec:info-geometry-variants"],
      blocks: [
        "swampland-connections-intro",
        "swampland-no-global-symmetry",
        "swampland-distance-conjecture",
        "swampland-island-of-consistency",
        "swampland-emergent-coupling",
        "quantum-brings-intro",
        "other-euler-intro",
      ],
    }),
    section({
      title: "Notes et remarques: Planck time and the computational horizon",
      label: "sec:info-complements",
      blocks: [
        "info-complements-intro",
        "reeb-operations-per-planck-comparison",
        "reeb-operations-per-planck-physical",
        "information-theoretic-time-properties",
        "golden-ratio-transport",
        "operational-entropy-properties",
        "planck-step-arithmetic-realisations",
        "golden-threshold-time-marker",
        "jet-planck-particle-spectrum",
        "virtual-particles-exceptional-divisor",
        "jet-planck-encodability-vs-scattering",
        "toffoli-lp-stability-comparison",
        "computational-horizon-remark",
        "geometry-of-incompleteness-horizon-reading",
        "q-exponential-taylor-comparison",
        "q-gaussian-solves-q-heat-comparison",
        "q-heat-kernel-peter-weyl-comparison",
        "stat-mech-computational-horizon",
        "stat-mech-computational-horizon-table-data",
        "information-paradox-incompleteness",
      ],
    }),
  ],
});
