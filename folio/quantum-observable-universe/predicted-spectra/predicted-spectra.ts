import { chapter, section } from "../../schema/builders";

/**
 * Chapter 13 — Predicted Particle Spectra.
 *
 * The catalogue of predicted particles, comparisons to CODATA, and the
 * Hartree / crystal-basis machinery used to derive specific spectra.
 * Sits at the start of Part III (Physical Realization).
 *
 * Phase 5 (2026-05-25): created by splitting archimedean-universe.
 * Receives 19 sections (228 blocks): fundamental fermions, pair
 * production, mesons + nucleons, stable nucleus + torus knots, EM
 * completeness, archimedean Hartree + crystal basis, Diophantine
 * stability, nuclear stability + decay, atomic shells, topological-
 * mass formula transcendence + Galois baryons + PL/SW duality.
 *
 * Story-arc placement: Part III "Physical Realization" Ch 13 — opens
 * the physical-realization part. Consumes the structural mechanism
 * (Part II) and outputs concrete predictions for comparison in the
 * Observations chapter (Ch 14).
 */
export default chapter({
  title: "Predicted Particle Spectra",
  label: "chap:predicted-spectra",
  sections: [
    // Owner ruling 2026-12-18 (17:31Z): Volume III takes R = the real
    // numbers and cites the lemma or definition that defines each model
    // quantity. This opening says how.
    section({
      title: "Reading the model over the real numbers",
      label: "sec:vol-iii-real-numbers",
      blocks: ["vol-iii-real-numbers-intro", "predicted-spectra-chapter-thread"],
    }),
    section({
      title: "Fundamental fermions",
      label: "sec:fundamental-fermions",
      blocks: [
        "fundamental-particles-intro",
        // Quark defs + properties re-homed to particle-interactions (Ch9)
        // per the cross-chapter triage — the nucleons there depend on them,
        // so the quark definitions are logically prior. This section is now
        // the lepton sector. neutrino-knot, borromean-quark and its table moved
        // to mass-theory sec:borromean-nucleon-pair-skein-flavor (2026-12-14,
        // reading order, #14479): the nucleon skein links them first.
        "electron-knot-example",
        "electron-braid-closure-figure",
        "linking-relations-table",
        "linking-relations-table-table1-data",
        "linking-relations-table-table2-data",
        "linking-relations-table-table3-data",
        "linking-relations-table-table4-data",
        "linking-relations-table-table5-data",
      ],
    }),
    section({
      title: "Pair production and knot-operator selection",
      label: "sec:pair-production-knot-operators",
      blocks: [
        "intro-pair-production-knot-operators",
        "q-value-transition-properties",
        "gamma-gamma-generates-particles",
        "breit-wheeler-pair-production-table-data",
        "knot-operator-selection-postulate",
        "knot-operator-selection-multichannel",
      ],
    }),
    section({
      title: "Mesons and nucleons",
      label: "sec:mesons-nucleons",
      blocks: [
        "intro-mesons-nucleons",
        "meson-formation-chain",
        "categorical-proton-table3-data",
        "categorical-proton-table2-data",
        "categorical-proton-table1-data",
      ],
    }),
    section({
      title: "Categorical proton and neutron",
      label: "sec:mesons-nucleons-categorical-proton-unique",
      blocks: [
        "mesons-nucleons-categorical-proton-unique-intro",
        "categorical-neutron-table-data",
        "borromean-closure-position-symmetry",
        "antiparticle-mirror-volume",
        "chirality-trefoil-electron-positron",
      ],
    }),
    section({
      title: "Stable nucleus and torus knots",
      label: "sec:stable-nucleus-torus-knots",
      blocks: [
        "intro-stable-nucleus-torus-knots",
        "stable-nucleus-valley",
        "torus-hopf-stability-comparison",
        "weak-vertex-left-projector-scope",
      ],
    }),
    section({
      title: "Gauge-coupling uniqueness and Chern--Simons Gram projection",
      label: "sec:em-completeness-gauge-coupling",
      blocks: [
        "intro-em-completeness-gauge-coupling",
        "force-carrier-spectral-interpretation",
        "em-completeness-interpretation",
        "em-coupling-projection-table2-data",
        "em-coupling-projection-interpretation",
        "em-coupling-chern-simons",
        "cs-gram-determinant-ratio",
        "cs-gram-ratio-is-algebraic",
        "cs-gram-ratio-is-algebraic-proof",
      ],
    }),
    section({
      title: "Bring infrared zero-mode and the self-consistent $\\alpha_{\\mathrm{EM}}$ fixed point",
      label: "sec:em-bring-zero-mode-fixed-point",
      blocks: [
        "em-bring-zero-mode-fixed-point-intro",
        "em-coupling-bring-zero-mode",
        "em-coupling-bring-zero-mode-proof",
        "photon-ir-zero-mode-bring",
        "photon-ir-zero-mode-bring-proof",
        "photon-ir-zero-mode-bring-mechanism",
        "alpha-em-derivation-open-problems",
        "em-coupling-projection-table1-data",
        "em-coupling-projection-discussion",
        "em-coupling-fixed-point",
        "em-coupling-fixed-point-proof",
        "alpha-em-form-b-c-pin-sensitivity-comparison",
      ],
    }),
    section({
      title: "Categorical Hartree energy and Bohr radius",
      label: "sec:em-completeness-gauge-coupling-e-hartree-categorical",
      blocks: [
        "em-completeness-gauge-coupling-e-hartree-categorical-intro",
        "e-hartree-categorical-derivation",
        "e-hartree-categorical-derivation-table1-data",
        "e-hartree-categorical-derivation-table2-data",
        "e-hartree-categorical-derivation-table3-data",
        "e-hartree-categorical-derivation-table4-data",
        "e-hartree-categorical-derivation-table5-data",
        "e-hartree-categorical-derivation-table6-data",
        "e-hartree-categorical-derivation-table7-data",
        "e-hartree-categorical-derivation-table8-data",
        "e-hartree-categorical-derivation-table9-data",
        "e-hartree-categorical-derivation-table10-data",
        "e-hartree-categorical-derivation-table11-data",
        "e-hartree-categorical-derivation-table12-data",
        "e-hartree-categorical-derivation-table13-data",
        "bohr-radius-categorical",
        "bohr-radius-categorical-interpretation",
      ],
    }),
    section({
      title: "Archimedean Hartree and crystal basis",
      label: "sec:archimedean-hartree-crystal",
      blocks: [
        "intro-archimedean-hartree-crystal",
        "bring-hyperbolic-knot-bloch-decomposition",
      ],
    }),
    section({
      title: "Bloch group and the Faddeev–Kashaev pentagon",
      label: "sec:archimedean-hartree-crystal-mass-tower-deeper",
      blocks: [
        "archimedean-hartree-crystal-mass-tower-deeper-intro",
      ],
    }),
    section({
      title: "Categorical fine-structure and color falsifiability",
      label: "sec:archimedean-hartree-crystal-alpha-em-categorical",
      blocks: [
        "archimedean-hartree-crystal-alpha-em-categorical-intro",
        "alpha-em-categorical-trace-ratio",
        "alpha-em-categorical-trace-ratio-table-data",
        "alpha-em-categorical-trace-ratio-interpretation",
        "alpha-em-shift-multiplicative-chain",
        "alpha-em-shift-multiplicative-chain-proof",
        "alpha-em-shift-multiplicative-chain-comparison",
        "alpha-em-shift-multiplicative-chain-significance",
        "schwinger-measure-computational-time",
        "schrodinger-color-falsifiability",
        "schrodinger-color-falsifiability-table4-data",
        "schrodinger-color-falsifiability-table3-data",
        "schrodinger-color-falsifiability-table2-data",
        "schrodinger-color-falsifiability-table1-data",
      ],
    }),
    section({
      title: "Integer stability and the Diophantine valley",
      label: "sec:integer-stability-diophantine",
      blocks: [
        "intro-integer-stability-diophantine",
        "integer-stability-consequences",
        "diophantine-valley",
        "diophantine-valley-table-data",
        "valley-stability",
      ],
    }),
    section({
      title: "Beta-decay skein surgery and the lepton continuant tower",
      label: "sec:nuclear-stability-decay",
      blocks: [
        "nuclear-stability-decay-intro",
        "beta-decay-skein-properties",
        "lepton-number-categorical-properties",
        "lepton-continuant-recurrence-comparison",
        "lepton-tower-witness",
        "lepton-tower-witness-table-data",
      ],
    }),
    section({
      title: "Tau-leptonic universality, chiral parity non-conservation, and spin parity",
      label: "sec:tau-universality-parity-spin",
      blocks: [
        "tau-universality-parity-spin-intro",
        "tau-leptonic-universality",
        "tau-leptonic-universality-proof",
        "tau-branching-ratio-witness",
        "tau-branching-ratio-witness-table2-data",
        "tau-branching-ratio-witness-table1-data",
        "parity-violation-skein-interpretation",
        "nuclear-spin-parity-table-data",
        "nuclear-spin-parity-comparison",
      ],
    }),
    section({
      title: "Hadron half-life, KMS passivity, and linking-density self-deformation",
      label: "sec:nuclear-stability-decay-hadron-half-life",
      blocks: [
        "nuclear-stability-decay-hadron-half-life-intro",
        "hadron-half-life-proof",
        "hadron-half-life-comparison",
        "hadron-half-life-fermi",
        "weak-kms-neutron-lifetime-comparison",
        "hadron-q-self-correction-table-data",
        "hadron-q-self-correction-comparison",
        "hadron-q-self-correction-interpretation",
      ],
    }),
    section({
      title: "Skein--Coulomb enhancement and Gröbner--Shirshov normal-form reduction",
      label: "sec:skein-coulomb-groebner-nf",
      blocks: [
        "skein-coulomb-groebner-nf-intro",
        "skein-coulomb-enhancement",
        "skein-coulomb-enhancement-table1-data",
        "skein-coulomb-enhancement-table2-data",
        "skein-coulomb-enhancement-interpretation",
        "annular-blob-coulomb-and-sylvester-decay",
        "annular-blob-coulomb-and-sylvester-decay-proof",
        "groebner-nf-computation",
        "groebner-nf-computation-table3-data",
        "groebner-nf-computation-table2-data",
        "groebner-nf-computation-table1-data",
        "kummer-shell-closure",
        "nf-computation-strategy",
        "skein-shell-correction",
        "skein-shell-correction-table-data",
      ],
    }),
    section({
      title: "Atomic shell eigenvalues, Rydberg scaling, and quantum dilogarithm volume",
      label: "sec:atomic-shells-foundations",
      blocks: [
        "atomic-shells-intro",
        "shell-structure-eigenvalues",
        "shell-structure-eigenvalues-proof",
        "shell-structure-eigenvalues-comparison",
        "shell-eigenvalue-properties",
        "p-shell-term-ratio-comparison",
        "quantum-dilogarithm-binding-energy",
        "quantum-dilogarithm-volume-consequences",
        "quantum-dilogarithm-volume-motivation",
      ],
      subsections: [
        section({
          title: "The Bohr model",
          label: "sec:bohr-model",
          blocks: [
            "bohr-model-intro",
            "bohr-model-from-scale-balance",
            "bohr-model-from-scale-balance-proof",
            "excitation-words-do-not-give-inverse-square",
            "excitation-words-do-not-give-inverse-square-proof",
            "bohr-model-physical-scale",
            "bohr-model-closure",
          ],
        }),
        section({
          title: "The Zeeman effect and the spin factor",
          label: "sec:zeeman-spin-factor",
          blocks: [
            "zeeman-spin-factor-intro",
            "zeeman-lande-spin-half",
            "curved-hodge-dirac-square",
            "twisted-plaquette-curvature",
            "dirac-square-spin-factor",
          ],
        }),
        section({
          title: "Fine structure: the Dirac operator with a mass and a potential",
          label: "sec:fine-structure",
          blocks: [
            "fine-structure-intro",
            "dirac-coulomb-large-component",
            "dirac-coulomb-first-order",
            "ribbon-twist-spin-orbit-eigenvalue",
            "bohr-kinetic-scale-from-dirac",
          ],
        }),
      ],
    }),
    section({
      title: "Reidemeister move accounting and sequential nuclear normal forms",
      label: "sec:reidemeister-action-normal-form",
      blocks: [
        "reidemeister-action-normal-form-intro",
        "reidemeister-action-table",
        "reidemeister-action-table-reading",
        "reidemeister-14c-decay-example",
        "topology-geometry-boundary",
        "topology-geometry-boundary-table-data",
        "shell-closure-normal-form-table4-data",
      ],
    }),
    section({
      title: "Quotient ideals $I_8, I_9$ and palindromic valley histograms",
      label: "sec:gs-ideals-palindromic-closure",
      blocks: [
        "gs-ideals-palindromic-closure-intro",
        "gs-quotient-ideals-i8-i9-remark",
        "optimal-normal-form-valley",
        "optimal-normal-form-valley-proof",
        "optimal-normal-form-valley-coefficients",
        "shell-closure-normal-form-table5-data",
        "shell-closure-normal-form-interpretation",
        "shell-closure-normal-form-table3-data",
        "shell-closure-normal-form-table2-data",
        "shell-closure-normal-form-table1-data",
        "rem-shell-closure-palindromic-histogram",
      ],
    }),
    section({
      title: "Chebyshev crossing coefficients and inter-shell torus operators",
      label: "sec:chebyshev-intershell-torus-operators",
      blocks: [
        "chebyshev-intershell-torus-operators-intro",
        "torus-knot-shell-binding-table1-data",
        "chebyshev-torus-coefficients-values",
        "inter-shell-operator-remark",
        "torus-knot-shell-binding",
        "torus-knot-shell-binding-table2-data",
        "torus-knot-shell-binding-table3-data",
        "torus-knot-shell-binding-proof",
        "torus-knot-shell-binding-comparison",
        "torus-knot-shell-binding-interpretation",
        "hopf-link-non-magic",
      ],
    }),
    section({
      title: "Skein polynomial zeros and nuclear-chart finiteness",
      label: "sec:atomic-shells-foundations-skein-finiteness-bound",
      blocks: [
        "atomic-shells-foundations-skein-finiteness-bound-intro",
        "skein-finiteness-bound-table1-data",
        "skein-finiteness-bound-table2-data",
        "skein-finiteness-bound-table3-data",
        "skein-finiteness-bound-table4-data",
        "skein-finiteness-bound-comparison",
        "skein-finiteness-bound-interpretation",
      ],
    }),
    section({
      title: "Spectral $\\mathcal{Q}_q$-value decomposition and shell construction rules",
      label: "sec:spectral-qvalue-shell-rules",
      blocks: [
        "spectral-qvalue-shell-rules-intro",
        "spectral-decomposition-qvalue-table2-data",
        "spectral-decomposition-qvalue-comparison",
        "spectral-decomposition-qvalue-table3-data",
        "spectral-decomposition-qvalue-table1-data",
        "spectral-decomposition-qvalue-interpretation",
        "spectral-decomposition-qvalue-geometric",
        "rj-inner-product-interpretation",
        "shell-construction-rules",
      ],
    }),
    section({
      title: "Atomic shells: per-element instances",
      label: "sec:atomic-shells-element-instances",
      blocks: [
        "atomic-shells-element-instances-intro",
        "electron-shells-hopf",
        "noble-gas-ionization-affinity",
        "noble-gas-characterization-proof",
        "noble-gas-characterization-interpretation",
        "noble-gas-characterization-table-data",
        "metallic-character-knot-interpretation",
        "francium-extremal-metal",
        "francium-extremal-metal-table-data",
        "hydrogen-shell-writhe",
        "hydrogen-orbitals",
        "hydrogen-orbital-tables",
      ],
    }),
    section({
      title: "Topological mass and volume-tower transcendence",
      label: "sec:topological-mass-formula-transcendence",
      blocks: [
        "topological-mass-formula-transcendence-intro",
        "hyperbolic-volumes-prose",
        "knot-formula-table",
        "knot-formula-table-table1-data",
        "knot-formula-table-table2-data",
        "knot-formula-table-table3-data",
        "knot-formula-table-table4-data",
        "knot-formula-table-table5-data",
        "single-volume-irrationality",
        "borel-zagier-qou-volumes",
        "three-knot-jet-order-independence",
      ],
    }),
    section({
      title: "Topological mass: Galois orbit and baryon periods",
      label: "sec:topological-mass-galois-baryons",
      blocks: [
        "topological-mass-galois-baryons-intro",
        "formal-chain-transcendence-remark",
        "yekutieli-transcendence-shadow",
        "implications-algebraic-independence",
        "implications-algebraic-dependence",
        "baryon-product-from-alt",
        "baryon-product-from-alt-proof",
        "golden-skew-dual-node-table-data",
        "golden-skew-dual-node-comparison",
        "golden-skew-dual-node-interpretation",
      ],
    }),
    section({
      title: "Topological mass: PL-SW algebraic-geometric duality",
      label: "sec:topological-mass-pl-sw-duality",
      blocks: [
        "topological-mass-pl-sw-duality-intro",
        "bar-self-dual-confinement-band-comparison",
        "golden-quartet-galois-interpretation",
      ],
    }),
    section({
      title: "Spectrahedral Phase Collapse, Tilting Rigidity, and Conformal Invariance",
      label: "sec:jwst-aeon-initiations",
      blocks: [
        "jwst-aeon-initiations-intro",
        "spectrahedral-phase-collapse-melt",
        "spectrahedral-phase-collapse-interpretation",
        "spectrahedral-phase-collapse-prior-art",
        "tilting-module-rigidity",
        "tilting-module-rigidity-context",
        "eigenspace-invariance-intro",
        "gauge-conformal-invariance-interpretation",
        "three-phase-balmer-cutoff",
        "gabriels-horn-differential-redshift-comparison",
        "outro-predicted-spectra",
      ],
    }),
    section({
      title: "Labelling molecular spectra by InChIKey",
      label: "sec:molecular-spectra-identifiers",
      blocks: ["molecular-spectra-identifiers"],
    }),
  ],
});
