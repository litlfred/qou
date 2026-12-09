import { chapter, section } from "../../schema/builders";

/**
 * Chapter 3: Braids and Knots.
 *
 * Categorical origin of braiding, braid group representations,
 * SU(2)/SO(3) framework, knot groups, quantum groups, abstract hadron
 * composites and topological mass, Möbius energy, and varying Euler
 * characteristic.
 *
 * Hadron/knot/bundle blocks absorbed from lifting-and-descent §11-12 during
 * chapter restructuring (2026-03).  Proton/neutron definitions moved
 * to the Descartes chapter (Option A: nuclear binding references the
 * abstract hadron, not specific particles).
 * Fluid dynamics and information theory moved to their own chapters.
 */
export default chapter({
  title: "Braids and Knots",
  label: "chap:path-integrals-braiding",
  sections: [
    section({
      title: "Introduction",
      label: "sec:path-integrals-intro",
      blocks: [
        "braids-and-knots-intro",
      ],
    }),

    // Detangler P5 split (2026-05-23): 19-block sec:categorical-braiding
    // split into braid-action + Hecke-eigenbasis.
    section({
      title: "Categorical origin of braiding: the braid action",
      label: "sec:categorical-braiding-action",
      blocks: [
        "categorical-braiding-intro",
        "braid-action-tensor",
        "braid-action-tensor-proof",
        "colour-singlet-flavour-generator",
        "colour-singlet-flavour-generator-proof",
        "colour-singlet-exterior-flavour-symmetric",
        "colour-singlet-exterior-flavour-symmetric-proof",
        "colour-relabel-singlet",
        "colour-relabel-singlet-proof",
        "colour-braid-commuting-singlet",
        "colour-braid-commuting-singlet-proof",
        "quantum-weyl-colour-swap",
        "quantum-weyl-colour-swap-proof",
        "colour-tube-monodromy-braided",
      ],
    }),
    section({
      title: "Categorical braiding: Hecke quotient and knot eigenbasis",
      label: "sec:categorical-braiding-hecke-eigenbasis",
      blocks: [
        "categorical-braiding-hecke-eigenbasis-intro",
      ],
      // Over-weight split (P4): 27-block section broken into 3
      // reading-order sub-arcs (Hecke quotient / Markov trace + normal
      // form / knot eigenbasis), matching the compound title. Order
      // preserved; parent keeps the intro.
      subsections: [
        section({
          title: "The Hecke quotient",
          label: "sec:categorical-braiding-hecke-quotient",
          blocks: [
            "markov-axioms-primitive",
            "jones-markov-trace",
            "jones-markov-trace-proof",
            "trace-locality-meets-gs-nonlocality",
            "trace-locality-meets-gs-nonlocality-proof",
            "hecke-satisfies-blitvic-hypothesis",
            "hecke-satisfies-blitvic-hypothesis-proof",
            "bar-involution",
            "braid-group-n-strand",
            "coxeter-strong-exchange",
            "coxeter-strong-exchange-proof",
            "coxeter-parabolic-transversal",
            "coxeter-parabolic-transversal-proof",
            "coxeter-tits-residue-collapse",
            "coxeter-tits-residue-collapse-proof",
            "coxeter-geometric-representation",
            "coxeter-geometric-representation-proof",
            "tau-assignment-tower-square",
            "tau-assignment-tower-square-proof",
            "folded-walk-jet-cutoff-and-interval-pruner",
            "folded-walk-jet-cutoff-and-interval-pruner-proof",
          ],
        }),
        section({
          title: "Markov trace and normal form",
          label: "sec:categorical-braiding-markov-trace-nf",
          blocks: [
            "markov-trace-inductive-limit",
            "trm-hopf-sigma1-sq-closed-form",
            "trm-hopf-sigma1-sq-closed-form-table1-data",
            "trm-hopf-sigma1-sq-closed-form-proof",
            "trm-hopf-sigma1-sq-closed-form-table2-data",
            "hecke-log-decomposition-table-data",
            "hecke-algebra-from-braiding",
            "f-bor-borromean-observable",
            "proton-normaliser-kl-coordinate",
            "borromean-word-minimal",
            "borromean-character-fibre",
            "hecke-normal-form",
            "polygonal-link-type",
            "alexander-theorem",
            "markov-theorem",
            "closure-unseen-subword",
            "substrate-massive-regime",
            "substrate-massive-regime-proof",
            "tl-is-the-xxz-chain",
            "chi-sym-alt-closed-form",
            "chi-sym-alt-closed-form-proof",
          ],
        }),
        section({
          title: "The knot eigenbasis",
          label: "sec:categorical-braiding-knot-eigenbasis",
          blocks: [
            "knot-eigenbasis-complete",
            "knot-eigenbasis-complete-proof",
            "knot-eigenbasis-complete-reading",
          ],
        }),
      ],
    }),

    section({
      title: "Braid group and symmetric group",
      label: "sec:braid-symmetric",
      blocks: [
        "braid-symmetric-intro",
        "braid-group",
        "knot-notation-convention",
        "knot-notation-convention-table2-data",
        "knot-notation-convention-table1-data",
        "fundamental-knots-operator-basis",
      ],
    }),

    section({
      title: "$\\mathrm{SU}(2)$ and $\\mathrm{SO}(3)$ framework",
      label: "sec:su2-so3",
      blocks: [
        "su2-so3-intro",
        "su2-basis",
        "su2-generators",
        "so3-generators",
      ],
    }),

    // prop:lagrange-resolvent-transform moved here from archimedean-universe/
    // sec:bring-algebraic-substructure per detangler P37 (2026-05-22).
    section({
      title: "Braid involutions and holonomy",
      label: "sec:braid-involutions",
      blocks: [
        "braid-involutions-intro",
        "lagrange-resolvent-transform",
        "lagrange-resolvent-transform-proof",
        "braid-twist-flip",
      ],
    }),

    section({
      title: "The trefoil knot",
      label: "sec:trefoil-knot",
      blocks: [
        "trefoil-knot-intro",
      ],
    }),

    // conj:jsj-decomposition-linearity relocated to
    // knots-particles-confinement §9 sec:atom-isotope-knots (2026-08-09).
    section({
      title: "Knot fundamental groups",
      label: "sec:knot-fundamental-groups",
      blocks: [
        "knot-fundamental-groups-intro",
      ],
    }),

    section({
      title: "Quantum integers at a root of unity",
      label: "sec:quantum-integers-root-of-unity",
      blocks: [
        "quantum-integer-steinberg-factorisation",
      ],
    }),

    // Closed braids in the solid torus (front F7, owner paste P14/P15, 2026-11-30).
    section({
      title: "Closed braids in the solid torus",
      label: "sec:closed-braid-geometry",
      blocks: [
        "braid-closure-geometry",
        "braid-closure-geometry-proof",
        "braid-closure-sim",
      ],
    }),

    section({
      title: "Universal enveloping algebras and quantum groups",
      label: "sec:enveloping-algebras",
      blocks: [
        "enveloping-algebras-intro",
        "quantum-su2",
        "q-casimir",
        "q-casimir-classical-limit",
        "q-casimir-classical-limit-proof",
        "q-casimir-exists",
        "q-casimir-exists-proof",
        "q-casimir-unique",
        "q-casimir-unique-proof",
        "r-matrix-braiding-structure",
        "r-matrix-braiding-structure-proof",
        "r-matrix-braiding",
        "colour-tower-ladder",
        "braid-operation-dispersion-table-data",
        "colour-ladder-massive-kenyon-chain",
        "colour-ladder-massive-kenyon-chain-proof",
        "braid-stiffness-damping",
        "braid-stiffness-damping-proof",
        "pontryagin-dual-coxeter-character",
        "pontryagin-dual-coxeter-character-proof",
      ],
    }),

    // ── Lepton–meson parallel ──────────────────────────────────────────
    // Keystone: 4₁ (Higgs) amphichiral => CS=0 => real complex volume;
    // cusp-shape bar-parity splits Vol + i*CS; meridian holonomy is a boost;
    // braid-word geodesic on the cusp torus collapses onto the disc-12 norm form.
    Object.freeze({
      title: "Leptons, mesons, and the Frobenius bridge",
      label: "sec:lepton-meson-parallel",
      blocks: [
        "lepton-meson-parallel-intro",
        "frobenius-lepton-meson-bridge",
        "frobenius-lepton-meson-bridge-proof",
        "hoefsmit-binding-amplitude",
        "hoefsmit-binding-amplitude-proof",
        "hoefsmit-toroidal-ladder-locus",
        "hoefsmit-toroidal-ladder-locus-proof",
        "three-strand-color-winding-rigidity",
        "three-strand-color-winding-rigidity-proof",
        "self-dual-higgs-real-volume",
        "self-dual-higgs-real-volume-proof",
        "self-dual-higgs-real-volume-reading",
        "cusp-shape-bar-parity",
        "meridian-holonomy-boost",
        "meridian-holonomy-boost-proof",
        "winding-lattice-norm-form",
        "winding-lattice-norm-form-proof",
        "meson-em-sinh-closed-form",
        "meson-em-sinh-closed-form-proof",
        "meson-qcg-fusion-identity",
        "meson-qcg-fusion-identity-proof",
        "q-difference-viewpoint-method",
        "alpha-em-habiro-bar-involution",
        "alpha-em-habiro-bar-involution-proof",
        "figure-eight-reeb-rotation",
        "figure-eight-reeb-rotation-proof",
        "pion-half-figure-eight",
        "pion-half-figure-eight-proof",
        "outro-braids-and-knots",
      ],
    }),

    // ── Arithmetic of the braid towers ───────────────────────────────
    // Finite, kernel-checked arithmetic (owner, 2026-12-03, issue #11010).
    // Moved here from the q-Langlands chapter, which moves to the
    // speculative paper (owner decision 2026-12-03).
    section({
      title: "Arithmetic of the braid towers",
      label: "sec:arithmetic-braid-towers",
      blocks: [
        "arithmetic-braid-towers-intro",
        "bring-frobenius-traces",
        "bring-frobenius-traces-proof",
        "braid-prime-tests-are-frobenius-tests",
        "bar-involution-cosymmetry-folding",
        "bar-involution-cosymmetry-folding-proof",
        "shaped-tetrahedra-qsc-and-nonabelian-stokes",
        "shaped-tetrahedra-qsc-and-nonabelian-stokes-proof",
      ],
    }),

    section({
      title: "Задачи: Worked Problems",
      label: "sec:braids-zadachi",
      blocks: [
        "braid-group-su2",
        "trefoil-operator-algebra",
      ],
    }),

    section({
      title: "Compléments sur l'algèbre de Hecke: Complements on the Hecke Algebra",
      label: "sec:braids-complements-hecke",
      blocks: [
        "braid-relations-as-structure-laws",
        "why-b3",
        "categorical-boson-fermion",
        "symmetric-quotient-colour",
        "colour-singlet-rescaled-bond-law",
        "colour-flavour-mirror-remark",
        "colour-relabel-remark",
        "braid-base-field",
        "braid-lifting-compatibility",
        "eigenbasis-structural-lemmas",
        "jones-markov-trace-stabilisation",
        "jones-markov-trace-formalization-note",
        "markov-disambiguation",
        "trace-locality-product-factorisation-check",
        "trace-locality-gs-non-locality",
        "trace-locality-gs-reconciliation",
        "trace-locality-nc-probability-reading",
        "hecke-blitvic-pair-partition-mechanism",
        "hecke-satisfies-blitvic-hypothesis-interpretation",
        "sniady-genus-grading-dimension-obstruction",
        "bar-involution-properties",
        "bar-involution-c5-algebraic-identities",
        "bar-involution-geometric-kac-sunada",
        "bar-involution-grading-lean-proofs",
        "h3-hecke-idempotents",
        "braid-link-types",
        "complements-folded-alcove-walks-weyl-chambers",
        "bar-involution-cosymmetry-folding-rostov-remark",
      ],
    }),

    section({
      title: "Compléments sur la trace de Markov: Complements on the Markov Trace",
      label: "sec:braids-complements-markov",
      blocks: [
        "affine-hecke-homology-prior-art",
        "burau-invariant-form-prior-art",
        "borromean-word-selection-remark",
        "markov-moves-brane-tower",
        "topological-vs-pl-link-type",
        "markov-trace-ambient-s3",
        "braid-closure-physical-reading",
        "exclusion-forces-convention-d",
        "stationary-measure-is-pivotal-trace",
        "knot-exhaustiveness",
        "feynman-eigenbasis",
        "first-order-taylor",
        "so3-generators-rotations",
        "quaternion-so3-motivation",
        "braid-twist-flip-relations",
        "holonomy-trefoil",
        "rho-s3-holonomy-exposition",
        "trefoil-knot-group",
        "knot-complement-group",
        "kronheimer-mrowka",
        "reducible-reps",
        "kirby-moves-chain-surgery",
      ],
    }),

    section({
      title: "Compléments sur les groupes quantiques: Complements on Quantum Groups",
      label: "sec:braids-complements-quantum-groups",
      blocks: [
        "uqsl2-roots-of-unity-sources",
        "enveloping-algebra",
        "quantum-su2-classical-limit",
        "q-casimir-remark",
        "divided-power-and-q-exponential-tangent-dictionary",
        "pair-determines-dispersion-lit",
        "braid-mechanics-reading",
        "facet-capacitor-reading",
        "frobenius-lepton-meson-bridge-interpretation",
        "hoefsmit-binding-amplitude-pion-reading",
        "meridian-exceptional-divisor-note",
        "winding-parity-sign-transport",
        "meson-em-sinh-ratio-reading",
        "meson-qcg-fusion-identity-mass-reading",
        "figure-eight-reeb-rotation-reeb-reading",
        "figure-eight-reeb-theta-value",
        "figure-eight-reeb-novelty-note",
        "figure-eight-muon-anchor-reading",
        "pion-half-figure-eight-formalization-note",
        "pion-half-figure-eight-decay-reading",
        "shaped-tetrahedra-qsc-and-nonabelian-stokes-complements",
      ],
    }),
  ],
});
