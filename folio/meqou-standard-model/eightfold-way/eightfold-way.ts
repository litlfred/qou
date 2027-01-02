import { chapter, section } from "../../schema/builders";

/**
 * Chapter 10: The Eightfold Way and Flavor Structure.
 *
 * Derives SU(3) flavor symmetry from QOU's three-strand braiding,
 * classifies the particles defined in Ch 9 (Knots, Particles, and
 * Confinement) into Eightfold Way multiplets, and connects
 * q-deformation to hyperbolic geometry and mass splitting.
 *
 * ANTI-FITTING DISCIPLINE: every claim in this chapter must trace
 * to QOU's categorical axioms. External papers (Gang–Yonekura,
 * Asselmeyer-Maluga, Klein-Kreisler et al.) provide evidence and
 * cross-checks, never axioms. Where external results align with
 * QOU derivations, state both the QOU derivation and the agreement.
 * Where they diverge, state the divergence honestly.
 *
 * Dependencies: Ch 6 (Braids and Knots), Ch 7 (Bring's Surface),
 * Ch 9 (Knots, Particles, and Confinement).
 *
 * New chapter created as part of the eightfold-way-chapter-2026-08-03
 * restructure.
 */
export default chapter({
  title: "The Eightfold Way and Flavor Structure",
  label: "chap:eightfold-way",
  sections: [
    // ── §1. The A₂ root system from three-strand braiding ────────
    section({
      title: "Flavour from braiding",
      label: "sec:a2-root-system",
      blocks: [
        "eightfold-intro",
        "eightfold-way-chapter-thread",
      ],
    }),

    // ── §2. q-Deformed weight lattice and flavor charge assignments ──
    section({
      title: "$q$-Deformed Weight Lattice and Flavor Charge Assignments",
      label: "sec:q-deformed-eightfold",
      renamedFrom: ["sec:flavor-representations"],
      blocks: [
        "q-deformed-flavor-charges-intro",
        "quantum-modules-no-symmetry",
        "quantum-modules-no-symmetry-proof",
        "q-deformation-weight-lattice",
        "two-hypercharges-note",
        "flavor-charge-assignments",
      ],
    }),

    // ── §3. The meson octet via tensor decomposition ─────────────
    section({
      title: "The meson octet via tensor decomposition",
      label: "sec:meson-octet",
      blocks: [
        "meson-octet-intro",
        "meson-octet-decomposition",
        "meson-octet-decomposition-proof",
        "meson-octet-traceless-split-scope",
        "meson-octet-naming",
        "meson-mass-splitting",
        "gmo-size-witten-veneziano-premise",
        "octet-mass-formula-second-order",
        "octet-mass-formula-second-order-proof",
        "mass-ansatz-content-dichotomy",
        "mass-ansatz-content-dichotomy-proof",
        "crossing-energy-second-order-discriminators",
        "crossing-energy-second-order-discriminators-proof",
        "gmo-epsilon-from-rung-law",
        "gmo-epsilon-from-rung-law-proof",
        "decuplet-q-casimir-curvature",
        "vector-meson-nonet",
        "chiral-sum-rules-leave-rho-mass-free",
        "chiral-sum-rules-leave-rho-mass-free-proof",
        "chiral-relations-leave-pion-decay-constant-free",
        "chiral-relations-leave-pion-decay-constant-free-proof",
        "strange-fusion-pair-selection-and-dashen-shift",
        "meson-fusion-reading-not-selected",
        "strange-down-ratio-no-word",
        "strange-down-ratio-no-word-proof",
        "strange-down-ratio-subword-scope",
      ],
    }),

    // ── §3b. Color algebra from octonionic stabilization (placed before the baryon sections: reading order, #14471) ──
    section({
      title: "Color algebra from octonionic stabilization",
      label: "sec:color-algebra",
      blocks: [
        "color-algebra-intro",
        "octonion-algebra",
        "fano-symmetries-lift-to-octonions",
        "fano-symmetries-lift-to-octonions-proof",
        "octahedral-quartic-pencil",
        "octahedral-quartic-pencil-proof",
        "color-su3-from-g2",
        "color-su3-from-g2-proof",
        "nearly-kahler-pairs-of-dimension-six",
        "nearly-kahler-pairs-of-dimension-six-proof",
        "four-homogeneous-nearly-kahler-models",
        "four-homogeneous-nearly-kahler-models-proof",
        "nearly-kahler-local-to-global",
        "nearly-kahler-local-to-global-proof",
        "homogeneous-nearly-kahler-six-manifolds",
        "homogeneous-nearly-kahler-six-manifolds-proof",
        "complexified-octonion-ladder-operators",
        "complexified-octonion-ladder-operators-proof",
        "sl-n-color-framing",
        "sl-n-color-framing-proof",
        "strand-pair-submodules",
        "strand-pair-submodules-proof",
        "sl-n-color-frame-scope",
        "uqsl3-colour-ribbon-twist",
        "uqsl3-colour-ribbon-twist-proof",
        "uqsl3-colour-ribbon-twist-scope",
        "garside-amphichirality-and-strong-cp-vanishing",
        "garside-amphichirality-and-strong-cp-vanishing-proof",
        "garside-amphichirality-and-strong-cp-vanishing-scope",
        "uqsl3-colour-casimir",
        "uqsl3-colour-casimir-proof",
        "uqsl3-colour-casimir-scope",
        "kuperberg-a2-spider-coend-and-qcd-scale-bridge",
        "kuperberg-a2-spider-coend-and-qcd-scale-bridge-proof",
        "kuperberg-a2-web-space-dimension-readings",
        "knot-holonomy-self-dual-routes",
        "knot-holonomy-self-dual-routes-proof",
        "knot-holonomy-amphichiral-route-fails",
        "knot-holonomy-ambient-involution-scope",
        "obstruction-class-forces-complex-type",
        "obstruction-class-forces-complex-type-proof",
        "obstruction-class-scope",
        "character-extension-obstruction",
      ],
    }),

    // ── §4a. Quantum Schur–Weyl duality, Borromean decuplet, and baryon octet ──
    section({
      title: "Quantum Schur–Weyl Duality, the Borromean Decuplet, and the Baryon Octet",
      label: "sec:baryon-multiplets",
      blocks: [
        "baryon-multiplets-intro",
        "flavoured-quantum-observable-universe",
        "volume-form-degree-scope",
        "sym2-gate-three-dim-object",
        "sym2-gate-three-dim-object-proof",
        "sym2-gate-self-dual-scope",
        "fibre-functor-cube-no-singlet",
        "fibre-functor-cube-no-singlet-proof",
        "singlet-criterion",
        "singlet-criterion-proof",
        "colour-triality-selection",
        "colour-triality-selection-proof",
        "cauchy-decomposition",
        "cauchy-decomposition-proof",
        "borromean-decuplet-derivation",
        "borromean-decuplet-derivation-proof",
        "delta-quartet-isospin-ladder",
        "decuplet-equal-spacing",
        "u-spin-coleman-glashow",
        "baryon-octet-decomposition",
        "baryon-octet-decomposition-proof",
        "lambda-sigma-diquark-commutant-and-borromean-ratio",
        "lambda-sigma-diquark-commutant-and-borromean-ratio-proof",
        "charge-free-octet-coleman-glashow-synthesis",
        "murphy-octet-q-deformed-gmo",
        "murphy-octet-q-deformed-gmo-proof",
        "murphy-octet-middle-orders",
        "murphy-octet-middle-orders-proof",
        "murphy-octet-register-reading",
        "coleman-glashow-second-order-discriminators",
        "coleman-glashow-second-order-discriminators-proof",
        "hecke-hook-idempotent-photon-pair",
        "hook-block-of-three-strands",
        "hook-block-of-three-strands-proof",
        "baryon-decuplet-pointer",
      ],
    }),

    // ── §4b. Constituent magnetic moments, axial coupling, and annular nonet mixing ──
    section({
      title: "Constituent Magnetic Moments, Axial Coupling, and Annular Nonet Mixing",
      label: "sec:baryon-magnetic-moments-annular-nonet",
      blocks: [
        "baryon-magnetic-moments-annular-nonet-intro",
        "constituent-magnetic-moment",
        "nucleon-q-tensor-element",
        "nucleon-q-tensor-element-proof",
        "shared-spin-isospin-element",
        "shared-g-within-large-nc-band",
        "shared-g-within-large-nc-band-proof",
        "magnetic-axial-joint-closure",
        "magnetic-axial-g-tension",
        "nonet-annular-singlet-and-borromean-discharge",
        "nonet-annular-singlet-and-borromean-discharge-proof",
        "cottingham-charge-sq-and-jucys-murphy-hyperfine",
        "cottingham-charge-sq-and-jucys-murphy-hyperfine-proof",
        "bag-pressure-balance-leaves-radius-free",
        "bag-pressure-balance-leaves-radius-free-proof",
        "generic-qou-flavor-yukawa-fcnc-and-jarlskog",
        "generic-qou-flavor-yukawa-fcnc-and-jarlskog-proof",
      ],
    }),

    // ── §6. Flavor–force dictionary, polarizability closure, and open problems ──
    section({
      title: "Flavor–Force Dictionary, Polarizability Closure, and Open Structural Problems",
      label: "sec:eightfold-open-problems",
      renamedFrom: ["sec:knot-particle-force-dictionary"],
      blocks: [
        "flavor-dictionary-open-problems-intro",
        "dictionary-flavor-layer",
        "torus-knot-flavour-labels-prior-art",
        "bring-genus-adams-cabling-three-generations",
        "bring-genus-adams-cabling-three-generations-proof",
        "bring-genus-adams-cabling-three-generations-scope",
        "split-tate-colour-curve-negative-j-disjointness",
        "split-tate-colour-curve-negative-j-disjointness-proof",
        "patch-variation-obstruction-aether-extension",
        "patch-variation-obstruction-aether-extension-proof",
        "rank3-companion-cayley-hamilton",
        "rank3-companion-cayley-hamilton-proof",
        "rsz-three-slope-splitting",
        "rsz-three-slope-splitting-proof",
        "palindromic-companion-slope-realizations",
        "palindromic-companion-slope-realizations-proof",
        "unipotent-stokes-commutant-dichotomy",
        "unipotent-stokes-commutant-dichotomy-proof",
        "klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes-scope",
        "cottingham-inelastic-breit-darwin",
        "cottingham-inelastic-breit-darwin-proof",
        "primitive-braid-rep-conductor-seven",
        "primitive-braid-rep-conductor-seven-proof",
        "odd-braid-rep-conductor-seven",
        "odd-braid-rep-conductor-seven-proof",
        "conductor-seven-twist-spectrum",
        "conductor-seven-twist-spectrum-proof",
        "sl2-channels-no-conductor-seven",
        "sl2-channels-no-conductor-seven-proof",
        "integer-spin-rank-three-levels",
        "integer-spin-rank-three-levels-proof",
        "su2-level-four-local-modules",
        "su2-level-four-local-modules-proof",
        "su2-level-four-conformal-embedding",
        "su2-level-four-conformal-embedding-proof",
        "flavour-colour-object-gates-blind",
        "flavour-colour-object-gates-blind-proof",
        "eightfold-open-problems",
      ],
    }),
  ],
});
