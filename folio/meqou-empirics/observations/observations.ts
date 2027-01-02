import { chapter, section } from "../../schema/builders";

/**
 * Chapter 7: Physical Observations.
 *
 * CODATA/PDG comparisons, experimental predictions, and proposed
 * experiments.  All setup (knot→particle mapping, mass formulas,
 * skein decomposition) lives in Ch. 6 (The Descartes Universe);
 * this chapter is purely observational data and predictions.
 */
export default chapter({
  title: "Physical Observations",
  label: "chap:observations",
  sections: [
    // ── Central result: overdetermination of q ──────────────────────────
    section({
      title: "The Aether Consistency Window",
      label: "sec:aether-consistency",
      renamedFrom: ["sec:substrate-consistency"],
      blocks: [
        "observations-intro",
        "observations-chapter-thread",
        "aether-consistency-intro",
        "einstein-ether-substrate",
        "substrate-consistency-window",
        "substrate-consistency-window-interpretation",
        "substrate-consistency-window-table4-data",
        "substrate-consistency-window-table3-data",
        "substrate-consistency-window-table2-data",
        "substrate-consistency-window-table1-data",
        "three-calibration-discipline-remark",
        "three-calibration-discipline-discussion",
      ],
    }),

    // ── Particle identification conjectures ────────────────────────────
    section({
      title: "Particle Identification Conjectures",
      label: "sec:particle-conjectures",
      blocks: [
        "particle-conjectures-intro",
        "higgs-t28",
      ],
    }),

    // ── Double-slit experiment ────────────────────────────────────────
    section({
      title: "Double-slit experiment",
      label: "sec:double-slit-experiment",
      blocks: [
        "double-slit-intro",
        "double-slit-massive-pattern",
        "q-double-slit-pattern-figure",
        "q-double-slit-pattern-sim",
        "double-slit-two-modes",
        "q-deformed-double-slit",
        "ghz-peres-mermin-and-su2-braid-comparison",
      ],
    }),

    // ── Substrate parameter from lepton masses ────────────────────────
    section({
      title: "Aether Deformation Parameter from Lepton Masses",
      label: "sec:aether-from-leptons",
      renamedFrom: ["sec:substrate-from-leptons"],
      blocks: [
        "substrate-from-leptons-intro",
        // Phase 7 orphan reconnection (2026-05-25):
        "epistemic-status-of-calibrations",
        // The μ–p residual: the two readings of the two-pin discrepancy,
        // the proved constraints on any correction, and what decides.
        "mu-p-residual-two-readings",
        "skein-mass-relation",
        "knot-volumes-verification",
        "knot-volumes-verification-table2-data",
        "knot-volumes-verification-table1-data",
        "building-block-knots",

        "building-block-knots-table1-data",
        "building-block-knots-table2-data",
        "building-block-knots-table3-data",
        "building-block-knots-table4-data",
        "building-block-knots-table5-data",
        "building-block-knots-table6-data",
        "building-block-knots-table7-data",
      ],
    }),

    // ── Mass predictions vs CODATA ───────────────────────────────────
    // Detangler P17 split (2026-05-22): the 24-block
    // sec:mass-predictions was split into method + per-particle
    // outputs (12 blocks) and specific derivations (12 blocks).
    section({
      title: "Mass predictions: methodology and validation",
      label: "sec:mass-predictions-method",
      blocks: [
        "mass-predictions-intro",
        "neutron-prediction-comparison",
        "elliptic-stability-locus",
        "neutron-prediction-comparison-interpretation",
        "neutron-prediction-comparison-table-data",
        "stability-cubic-plot",
        "stability-cubic-plot-table-data",
        "q-stability-ranges",
        "q-stability-ranges-table-data",
        "mass-ratio-predictions",
        "mass-predictions-data",
        "mass-comparison-table",
        "mass-comparison-table-table4-data",
        "mass-comparison-table-table3-data",
        "mass-comparison-table-table2-data",
        "mass-comparison-table-table1-data",
        "atom-mass-full-hecke",
        "atom-mass-full-hecke-table-data",
      ],
    }),
    // Owner, 2026-12-04: "condtional needs conjecture in a paper and llinked in things like
    // accuracy dashboard... conditonallity should be clear". One conjecture per hypothesis
    // behind a Conditional row of the accuracy scorecard; each row links here.
    section({
      title: "Conditional hypotheses: Pauli fold ladder and FCC Coulomb geometry",
      label: "sec:conditional-prediction-hypotheses",
      blocks: [
        "conditional-hypotheses-intro",
        "layer-spacing-law",
        "fold-level-ladder-how-it-fits",
        "edge-share-markov-power-uncapped",
        "closed-edge-carries-turnback",
        "bond-share-is-projector-trace",
        "projector-share-port-bound",
        "projector-share-port-bound-proof",
        "bond-energy-counts-both-ends",
        "two-ended-share-half",
        "two-ended-share-half-proof",
        "quartet-weight-not-port-share",
        "quartet-weight-not-port-share-proof",
        "quartet-cell-term",
        "closed-quartet-share",
        "closed-quartet-share-proof",
        "quartet-bonds-close-loop",
        "quartet-loop-half",
        "quartet-loop-half-proof",
        "invariant-cell-empty-or-full",
        "invariant-cell-empty-or-full-proof",
        "closes-only-on-zero-weight",
        "modular-level-weight",
        "modular-level-weight-proof",
        "folded-density-radius-law",
        "folded-density-radius-law-proof",
        "yukawa-profile-second-moment",
        "yukawa-profile-second-moment-proof",
        "coulomb-radius-law-h",
        "coulomb-radius-law-l2",
        "folded-yukawa-shell-term",
        "shell-average-order-width-free",
        "shell-average-order-width-free-proof",
        "folded-yukawa-well-volume-and-matching",
        "folded-yukawa-well-volume-and-matching-proof",
        "bond-fall-off-along-a-line",
        "bond-fall-off-along-a-line-proof",
        "bond-layer-and-point-response",
        "bond-layer-and-point-response-proof",
        "coulomb-cell-fibre-steps",
        "coulomb-cell-mirror-fork",
        "coulomb-cell-mirror-fork-proof",
        "fcc-site-sum-ball-limit-conjectures",
        "fcc-charge-pair-energy",
        "fcc-charge-pair-energy-proof",
        "watson-fcc-thomson-blob-coulomb",
        "fcc-discrete-poisson-coulomb",
        "mirror-coulomb-error-cancellation",
        "mirror-coulomb-error-cancellation-proof",
      ],
    }),
    section({
      title: "Conditional hypotheses: electroweak fixed points and nine-strand BBN saddles",
      label: "sec:conditional-hypotheses-electroweak-nine-strand",
      blocks: [
        "conditional-hypotheses-ew-nine-strand-intro",
        "alpha-em-two-loop-bloch-schwinger",
        "two-loop-coefficient-free",
        "two-loop-coefficient-free-proof",
        "electroweak-vev-fixed-point",
        "electroweak-vev-tree-factor-pointer",
        "electroweak-unitarity-triangle-conjecture",
        "weak-axial-cabibbo-cayley",
        "weak-axial-cabibbo-consequences",
        "weak-axial-cabibbo-consequences-proof",
        "heavy-quark-yukawa-boundary-locks",
        "heavy-quark-q-clebsch-quantum-trace",
        "chiral-light-quark-mass-laws",
        "chiral-mass-laws-content",
        "chiral-mass-laws-content-proof",
        "neutron-lifetime-weak-bridge",
        "nine-strand-saddle-factorises",
        "nine-strand-saddle-release",
        "nine-strand-saddle-release-proof",
        "nine-strand-hopf-quantum",
        "weyl-balanced-finite-qdilog-scale",
        "weyl-balanced-mode-bar-even",
        "weyl-balanced-mode-bar-even-proof",
        "tritium-mirror-coulomb-closure",
        "tritium-mirror-coulomb-closure-proof",
        "tritium-charge-symmetry-reading",
        "nine-strand-electron-anchor",
      ],
    }),
    section({
      title: "Conditional hypotheses: port budgets, weak $\\beta$-functionals, and lepton relations",
      label: "sec:conditional-hypotheses-ports-beta-leptons",
      blocks: [
        "conditional-hypotheses-ports-beta-leptons-intro",
        "min-rule-largest-local-budget",
        "min-rule-largest-local-budget-proof",
        "per-nucleon-port-budget",
        "bond-share-is-contact-count",
        "hbar-slope-limit",
        "hbar-slope-limit-proof",
        "hbar-derivative-reading",
        "np-split-galois-pairing",
        "np-bound-electron-linking",
        "weak-amplitude-weight-trace",
        "gibbs-vertex-state",
        "em-coupling-form-b-additive",
        "form-b-two-loop-exclusive",
        "form-b-two-loop-exclusive-proof",
        "muon-lepton-relation",
        "muon-lepton-relation-comparison",
        "muon-law-and-its-unit",
        "muon-law-and-its-unit-proof",
        "muon-dressing-not-fixed",
        "muon-dressing-not-fixed-proof",
        "muon-word-and-step-independent",
        "muon-word-and-step-independent-proof",
        "muon-law-form-fixes-letters",
        "muon-law-form-fixes-letters-proof",
        "lepton-equipartition",
        "equipartition-chooses-the-tau",
        "equipartition-chooses-the-tau-proof",
        "equipartition-not-from-symmetry",
        "equipartition-not-from-symmetry-proof",
        "sign-of-q-from-lepton-relation",
        "sign-of-q-from-lepton-relation-proof",
        "q-above-one-from-mass-relations",
        "q-above-one-from-mass-relations-proof",
        "real-q-from-lepton-relation",
        "real-q-from-lepton-relation-proof",
        "normaliser-power-from-mass-relations",
        "normaliser-power-from-mass-relations-proof",
        "normaliser-at-the-two-roots",
        "normaliser-at-the-two-roots-proof",
        "singlet-sum-over-orderings",
        "singlet-sum-over-orderings-proof",
        "rem-hbar-square-cone-jackson",
        "rem-cone-nonabelian-stokes",
      ],
    }),
    section({
      title: "Conditional hypotheses: nucleon isospin splitting, deuteron bonds, and radiative shifts",
      label: "sec:conditional-hypotheses-isospin-deuteron-radiative",
      blocks: [
        "conditional-hypotheses-isospin-deuteron-radiative-intro",
        "type-b-higgs-pole-split-conjecture",
        "borromean-diquark-quadrupole-split-conjecture",
        "cabibbo-flavor-breaking-and-exchange-moment-conjecture",
        "cottingham-np-split-conjecture",
        "baryon-number-superselection",
        "ruled-trace-deuteron-bond",
        "deuteron-counit-skein-binding",
        "seifert-gram-jacobian",
        "seifert-gram-jacobian-proof",
        "alpha-preformation-unity",
        "alpha-width-below-wkb",
        "alpha-width-below-wkb-proof",
        "alpha-preformation-reading",
        "neutron-outer-radiative-dressing",
        "sirlin-outer-dressing-endpoint",
        "sirlin-outer-dressing-endpoint-proof",
        "beta-transfer-matrix-per-quark-scale",
        "beta-step-scale-additivity",
        "beta-step-scale-additivity-proof",
        "fcc-gamow-teller-halflife-selection",
        "inner-gamma-w-radiative-box-beta-shift-conjecture",
        "lamb-literature-cut-moment",
        "lamb-literature-cut-moment-proof",
        "lamb-real-state-cut",
        "lamb-real-state-cut-proof",
        "lamb-self-energy-real-state",
        "lamb-higher-order-terms",
        "substrate-parameter-locality",
      ],
    }),
    section({
      title: "Mass predictions vs Feynman amplitudes",
      label: "sec:mass-predictions-method-feynman-qou-comparison",
      blocks: [
        "mass-predictions-method-feynman-qou-comparison-intro",
        "feynman-qou-comparison",
        "feynman-qou-comparison-table2-data",
        "feynman-qou-comparison-table1-data",
        "neutron-proton-mass-splitting-comparison",
        "mass-formula-validation",

        "mass-formula-validation-table1-data",
        "mass-formula-validation-table2-data",
        "mass-formula-validation-table3-data",
        "mass-formula-validation-table4-data",
        "mass-formula-validation-table6-data",
        "mass-formula-validation-table7-data",
        "mass-formula-validation-table8-data",
        "mass-formula-validation-table9-data",
      ],
    }),
    section({
      title: "Mass predictions: per-particle derivations",
      label: "sec:mass-predictions-derivations",
      blocks: [
        "mass-predictions-derivations-intro",
        "dressed-quark-numerology-at-q0",
        // Phase 7 orphan reconnection (2026-05-25):
        "m-tau-knot-prediction",
        "pion-exchange-magnetic-shift",
        "second-doublet-threshold",
        "pion-length-scale-maps",
        "miyazawa-mec-twostage-mb-and-cat6-pion-scales-comparison",
        "coupled-qou-beyond-sm-predictive-system-comparison",
        "nonabelian-koszul-and-generic-strand-pullback-comparison",
      ],
    }),
    section({
      title: "Terminal resolution",
      label: "sec:mass-predictions-derivations-terminal-resolution-proof",
      blocks: [
        "mass-predictions-derivations-terminal-resolution-proof-intro",
        "terminal-resolution-cz",

      ],
    }),

    // ── Beta decay: half-lives and nuclear data ─────────────────────────
    // Detangler P18 split (2026-05-22): the 25-block
    // sec:beta-decay-observations was split into the categorical
    // β-decay mechanism (Q-value + half-life + tritium worked
    // example) and the magic-shell consequences (trace ratio,
    // magic-numbers-from-q, Strutinsky).
    section({
      title:
        "Beta decay as $\\operatorname{Im}\\mathfrak{V}$: $Q$-values, half-life, and tritium",
      label: "sec:beta-decay-mechanism",
      blocks: [
        "beta-decay-observations-intro",
        "qvalue-observation",
        "qvalue-observation-table-data",
        "hadron-half-life-verification",

        "hadron-half-life-verification-table1-data",
        "hadron-half-life-verification-table2-data",
        "hadron-half-life-verification-table3-data",
        "hadron-half-life-verification-table4-data",
        "hadron-half-life-verification-table5-data",
        "hadron-half-life-verification-table6-data",
      ],
    }),
    section({
      title: "Half-life regimes and the $N_V$ tower",
      label: "sec:beta-decay-mechanism-hadron-half-life",
      blocks: [
        "beta-decay-mechanism-hadron-half-life-intro",
        "hadron-half-life-verification-table7-data",
        "hadron-half-life-regimes",
        "n-v-tower-depth-ninety",
        "n-v-leading-order-derivation",
        "half-life-shell-worked",
        "half-life-shell-worked-table-data",
        "half-life-as-q-probe",
        "tritium-decay-knot-equation",
      ],
    }),
    section({
      title:
        "Beta decay: magic-shell structure and complex-volume consequences",
      label: "sec:beta-decay-magic-shells",
      blocks: [
        "beta-decay-magic-shells-intro",
        "nitrogen-14-threading",
        "trace-ratio-interpretation",
        // Detangler R3 (2026-05-23): 6-row verification-nuclei
        // trace-ratio table extracted from
        // trace-ratio-interpretation.md.
        "trace-ratio-interpretation-table-data",
      ],
    }),
    section({
      title: "Magic numbers and the $k=12$ barrier",
      label: "sec:beta-decay-magic-shells-k12-barrier-bypass",
      blocks: [
        "beta-decay-magic-shells-k12-barrier-bypass-intro",
        "magic-numbers-from-q",
        "magic-numbers-from-q-computation",
        "spin-orbit-ladder-ribbon-exclusion",
        "spin-orbit-ladder-ribbon-exclusion-proof",
        "k12-barrier-bypass",
        "q-deformed-nuclear-models-comparison",
        "shell-threading-conjecture",
        "bw-mass-decomposition-dictionary",
        // Detangler R3 (2026-05-23): 7-row BW-to-Schur-Weyl
        // dictionary extracted from bw-mass-decomposition-dictionary.md.
        "bw-mass-decomposition-dictionary-table-data",
        "strutinsky-from-graded-trace",
      ],
    }),

    // ── Large-scale observations ──────────────────────────────────────
    section({
      title: "Large-Scale Observations",
      label: "sec:large-scale",
      blocks: [
        "large-scale-intro",
        "cmb-torsion-data",
        "gravity-emergent",
        "gravity-spectral-prefactor-interpretation",
        "gravity-emergent-data",
        "topological-defects",
        "topological-defects-data",
      ],
    }),

    // ── Nuclear stability and the valley ────────────────────────────────
    section({
      title: "Nuclear Stability",
      label: "sec:nuclear-stability-observations",
      blocks: [
        "nuclear-stability-observations-intro",
        "valley-table",
        // Detangler R3 (2026-05-23): 7-row representative-isotopes
        // table extracted from valley-table.md.
        "valley-table-data",
        "hydrogen-knot-structure",

        "hydrogen-knot-structure-table1-data",
        "hydrogen-knot-structure-table2-data",
        "hydrogen-knot-structure-table3-data",
        "sdp-regime-switch",
        "sdp-regime-switch-table-data",
        "sdp-regime-switch-interpretation",
        "alpha-decay-gamow-tunneling",
        "row2-coulson-bent-and-bcs-alpha-preformation-comparison",
        "surface-skin-exchange-quartet-terms",
        "exchange-and-skin-lower-mirror-splitting",
        "exchange-and-skin-lower-mirror-splitting-proof",
        "surface-symmetry-skin-and-alpha-quartet-comparison",
      ],
    }),

    // ── Strangelet stability ─────────────────────────────────────────────
    section({
      title: "Strangelet crossing energy and Hopf-diquark deconfinement",
      label: "sec:strangelet-stability",
      blocks: [
        "strangelet-intro",
        "strangelet-quark-charges",
        "strangelet-witten-stability",
        "hopf-diquark-remark",
        "hopf-diquark-physical",
        "hopf-diquark-crossing-energy",
      ],
    }),
    section({
      title: "Strangelets in neutron-star mergers",
      label: "sec:strangelet-cfl-eos-signatures",
      blocks: [
        "strangelet-cfl-eos-signatures-intro",
        "strangelet-merger-signature",
        "strangelet-double-beta",
        "strangelet-double-beta-minimal-path",
        "strangelet-double-beta-interpretation",
      ],
    }),

    // ── Precision tests ─────────────────────────────────────────────
    // (P8 split: 21-block sec:small-scale → 3 focused sections)
    section({
      title: "Precision Tests",
      label: "sec:precision-tests",
      blocks: [
        "precision-tests-intro",
        "photonic-hall-data",
        "fine-structure-observation",
        "fine-structure-observation-table2-data",
        "fine-structure-observation-table1-data",
        "fine-structure-data",
        "color-confinement-observation",
        "color-confinement-observation-table-data",
        "physics-names-knot-operations",
        "physics-names-knot-operations-table-data",
        "lepton-discrepancies",
        "lepton-anomalies-data",
      ],
    }),

    // ── Proton radius and gravity ─────────────────────────────────────
    section({
      title: "Proton Radius, Gravity Tests and the $W$-Boson Mass",
      label: "sec:proton-gravity-tests",
      blocks: [
        "proton-gravity-tests-intro",
        "proton-radius-puzzle",
        "charge-radius-routes-scope",
        "proton-radius-data",
        "entropic-gravity",
        "entropic-gravity-data",
        "local-aether-q-comparison",
        "w-boson-mass-discrepancy",
        "w-boson-mass-discrepancy-table1-data",
        "w-boson-mass-discrepancy-table2-data",
        "w-boson-mass-discrepancy-table3-data",
        "w-boson-mass-discrepancy-table4-data",
        "w-boson-mass-discrepancy-table5-data",
        "w-boson-mass-discrepancy-table6-data",
        "w-boson-mass-discrepancy-table7-data",
      ],
    }),

    // ── Crystal resonance experiments ─────────────────────────────────
    section({
      title: "Crystal Resonance Experiments",
      label: "sec:crystal-resonance",
      blocks: [
        "crystal-resonance-intro",
        "fcc-bragg-reflection",
        "fcc-bragg-reflection-proof",
        "crystal-probe-q",
        "substrate-telescope",
        "lattice-layout",
        "magnetic-friction",
        "crystal-resonance-data",
        "crystal-resonance-planned",
        "crystal-resonance-experiments",
        "bec-vortex-data",
        "ns-blowup-physical-evidence",
      ],
    }),

    // ── Breit–Wheeler pair creation ────────────────────────────────────
    section({
      title: "Breit--Wheeler Pair Creation",
      label: "sec:breit-wheeler-pair-creation",
      blocks: [
        "breit-wheeler-pair-creation-intro",
        "pair-creation-energy",
      ],
    }),

    // ── Complexity and interpretation ──────────────────────────────────
    section({
      title: "Complexity and Interpretation",
      label: "sec:complexity-interpretation",
      blocks: [
        "complexity-interpretation-intro",
        "fermion-boson-chart-localization",
        "crossing-energy-interpretation",
        "einstein-nonsymmetric-metric-comparison",
        "time-reversal-energy-barrier",
        "virtual-subword-remark",
        "vacuum-polarization-virtual-pairs",
        // Detangler R3 (2026-05-23): 6-row QFT-to-QOU dictionary
        // extracted from vacuum-polarization-virtual-pairs.md.
        "vacuum-polarization-virtual-pairs-table-data",
        "cp-violation-evidence",
      ],
    }),

    // ── Non-comm probability framework (broadly useful, resolves #649) ─
    section({
      title: "Markov-trace GNS subfactor and centred Hecke variance",
      label: "sec:non-comm-probability-q-clt",
      blocks: [
        "non-comm-probability-intro",
        "algebraic-gns-completion",
        "algebraic-gns-embedding-interpretation",
        "non-commutative-probability-dictionary-table-data",
        "q-plancherel-asymptotic-skeleton",
        "q-plancherel-asymptotic-skeleton-proof",
        "centered-hecke-variance-positive-interpretation",
        "centered-hecke-variance-positive-table-data",
        "centered-hecke-variance-positive-comparison",
      ],
    }),
    section({
      title: "Macroscopic Gaussian wash-out, brane-tower decay, and transcendence signatures",
      label: "sec:macroscopic-washout-transcendence-signatures",
      renamedFrom: ["sec:transcendence-signatures"],
      blocks: [
        "macroscopic-washout-transcendence-intro",
        "archimedean-macroscopic-washout",
        "brane-tower-q-laplacian-decay-interpretation",
        "brane-tower-q-laplacian-decay-comparison",
        "cfs-comparison-summary",
        "transcendence-signatures-intro",
        "observables-algebraic-independence",
      ],
    }),

    // ── Interactive simulations ───────────────────────────────────────
    section({
      title: "Interactive Simulations",
      label: "sec:simulations",
      blocks: [
        "simulations-intro",
        "q-double-slit",
        "double-slit-analytical",
        "brings-surface-simulator",
        "quantum-brings-surface",
        "beta-decay-simulator",
        "beta-decay-simulator-table-data",
        "outro-observations",
      ],
    }),

    // Owner ruling 2026-12-18: comparisons with experiment live in Vol III.
    // Moved from the quantum-networks-and-entanglement chapter; each cites the block it tests.
    section({
      title: "Comparisons: Quantum Networks and Entanglement",
      label: "sec:comparisons-quantum-networks-and-entanglement",
      blocks: [
        "comparisons-quantum-networks-and-entanglement-intro",
        "tetrahedral-electrical-stokes-binding-benchmark",
        "tetrahedron-loop-routing-numerical-comparison",
      ],
    }),

    // Owner ruling 2026-12-18: comparisons with experiment live in Vol III.
    section({
      title: "Comparisons: Bring's Surface",
      label: "sec:comparisons-brings-surface",
      blocks: [
        "comparisons-brings-surface-intro",
        "bring-s5-isotropy-and-lattice-greens-pole-comparison",
        "generalized-bring-tower-and-n5-uniqueness-comparison",
      ],
    }),

    // Owner ruling 2026-12-18: comparisons with experiment live in Vol III.
    // Moved from the mass-endomorphism chapter; each cites the block it tests.
    section({
      title: "Comparisons: The Mass Endomorphism",
      label: "sec:comparisons-mass-endomorphism",
      blocks: [
        "comparisons-mass-endomorphism-intro",
        "recomputed-low-isotope-mass-table",
        "recomputed-low-isotope-mass-table-table1-data",
        "recomputed-low-isotope-mass-table-table2-data",
        "recomputed-low-isotope-mass-table-table3-data",
        "recomputed-low-isotope-mass-table-table4-data",
        "categorical-mass-markov-comparison",
      ],
    }),

    // Owner ruling 2026-12-18: comparisons with experiment live in Vol III.
    section({
      title: "Comparisons: Knots, Particles, and Confinement",
      label: "sec:comparisons-knots-particles-confinement",
      blocks: [
        "comparisons-knots-particles-confinement-intro",
        "lepton-seifert-cutoff-and-boson-bar-plancherel-order-comparison",
        "borromean-pure-braid-uniqueness-and-neutron-orientation-comparison",
        "su3-goldstone-cloud-and-unit-tetrahedron-weight-comparison",
      ],
    }),

    // Owner ruling 2026-12-18: comparisons with experiment live in Vol III.
    // Moved from the eightfold-way chapter; each cites the block it tests.
    section({
      title: "Comparisons: The Eightfold Way and Flavor Structure",
      label: "sec:comparisons-eightfold-way",
      blocks: [
        "comparisons-eightfold-way-intro",
        "strange-fusion-pair-selection-and-dashen-shift-comparison",
        "cottingham-charge-sq-and-jucys-murphy-hyperfine-comparison",
        "cottingham-inelastic-breit-darwin-comparison",
        "kuperberg-a2-spider-coend-and-qcd-scale-bridge-comparison",
        "nonet-annular-singlet-and-borromean-discharge-comparison",
        "chiral-quark-b3-slots-and-jarlskog-cp-comparison",
      ],
    }),

    // Owner ruling 2026-12-18: comparisons with experiment live in Vol III.
    // Moved from the mass-theory chapter; each cites the block it tests.
    section({
      title: "Comparisons: Mass Analysis",
      label: "sec:comparisons-mass-theory",
      blocks: [
        "comparisons-mass-theory-intro",
        "proton-muon-stokes-ahat-and-factor-two-comparison",
        "flavor-split-substrate-comparison",
        "flavor-split-substrate-codata-comparison",
        "derived-mass-formula-light-isotopes-comparison",
        "derived-mass-formula-light-isotopes-table1-data",
        "unified-iterative-correction-comparison",
        "atomic-q-reeb-mirror-comparison",
        "type-b-muon-equipartition-discharge-comparison",
        "muon-n5-connector-and-frechet-comparison",
        "binding-error-amplification-comparison",
        "tower-pair-equality-fixed-level-comparison",
      ],
    }),

    // Owner ruling 2026-12-18: comparisons with experiment live in Vol III.
    // Moved from the nuclear-interactions chapter; each cites the block it tests.
    section({
      title: "Comparisons: Nuclear Interactions and Binding",
      label: "sec:comparisons-nuclear-interactions",
      blocks: [
        "comparisons-nuclear-interactions-intro",
        "inner-gamma-w-radiative-box-beta-shift-comparison",
        "cabibbo-flavor-breaking-and-exchange-moment-comparison",
        "fcc-gamow-teller-halflife-benchmarks",
        "electroweak-unitarity-triangle-comparison",
        "borromean-diquark-quadrupole-split-comparison",
        "cottingham-np-split-comparison",
        "neutron-proton-cottingham-kms-comparison",
        "type-b-higgs-pole-split-comparison",
        "qbeta-counit-descending-comparison",
        "few-body-tensor-hall-post-comparison",
        "yukawa-resolvent-formfactor-a3-coulomb-shape-comparison",
        "triton-axial-mec-and-zerofit-h2o-lvap-comparison",
        "fujita-miyazawa-3n-bbn-qvalues-comparison",
        "alpha-cluster-dumbbell-and-halo-geometry-comparison",
        "simplicial-jm4-topological-regime-splice-comparison",
        "color-tube-extensive-channel-and-spectral-pair-weight-comparison",
        "fcc-simplicial-dihedral-closure-and-geometric-ratios-comparison",
        "kashiwara-crystal-a3-d3-and-watson-fcc-coulomb-benchmark",
        "unified-2548-nuclide-topological-atlas-weld-comparison",
        "unified-bstarstar-comparison",
        "jucys-murphy-four-row-wigner-cusp-benchmark",
        "framing-spin-orbit-shell-and-yukawa-mirror-coulomb-comparison",
        "nilsson-deformed-shell-and-oddodd-pairing-comparison",
        "otsuka-monopole-tensor-iron-peak-comparison",
        "level-3a-two-row-isobaric-parabola-benchmark",
        "isobaric-perturbation-wigner-and-atomic-rearrangement-comparison",
        "lipkin-nogami-shared-core-qbeta-qalpha-comparison",
        "droplet-isobaric-and-davies-nix-slope-comparison",
        "seniority-alpha-preformation-and-qalpha-split-benchmark",
        "radial-star-self-consistent-qalpha-and-prolate-wkb-benchmark",
        "shared-cluster-octupole-alpha-and-spin-projected-beta-comparison",
        "composite-beta-shape-and-benchmark-upgrade-comparison",
      ],
    }),

    // Owner ruling 2026-12-18: comparisons with experiment live in Vol III.
    // Moved from the molecular-construction chapter; each cites the block it tests.
    section({
      title: "Comparisons: Molecular Construction from Nucleon Braids",
      label: "sec:comparisons-molecular-construction",
      blocks: [
        "comparisons-molecular-construction-intro",
        "kutzelnigg-hybridization-and-zero-fit-lvap-comparison",
        "core-valence-koszul-hybridization-and-bond-angles-comparison",
      ],
    }),

    // Owner ruling 2026-12-18: comparisons with experiment live in Vol III.
    // Moved from the organic-chemistry chapter; each cites the block it tests.
    section({
      title: "Comparisons: Organic Chemistry from Hopf Chains",
      label: "sec:comparisons-organic-chemistry",
      blocks: [
        "comparisons-organic-chemistry-intro",
        "chain-ring-comparison-table1-data",
        "chain-ring-comparison-table2-data",
        "chain-ring-comparison-interpretation",
        "organic-gb-confinement-toolbox-comparison",
      ],
    }),

    // Owner tap 2026-12-18 23:21Z (intro-review correction 4): evaluations at
    // the physical q0 move out of the Vol I chapter Mechanics of the Aether.
    section({
      title: "Comparisons: Mechanics of the Aether",
      label: "sec:comparisons-mechanics-of-the-aether",
      blocks: [
        "comparisons-mechanics-of-the-aether-intro",
        "planck-computation-at-q0",
        "q-heat-kernel-computational-fallback",
      ],
    }),
    // Owner ruling 2026-12-18: comparisons with experiment live in Vol III.
    // Moved from the fluid-dynamics chapter; each cites the block it tests.
    section({
      title: "Comparisons: Fluid Dynamics of the Brane",
      label: "sec:comparisons-fluid-dynamics",
      blocks: [
        "comparisons-fluid-dynamics-intro",
        "equatorial-polar-kinetic-and-simplicial-hodge-benchmark",
        "half-twist-dihedral-framing-and-pion-sphere-ladder-benchmark",
      ],
    }),
  ],
});
