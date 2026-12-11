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
      title: "Categorical origin of braiding: the braid action",
      label: "sec:categorical-braiding-action",
      renamedFrom: ["sec:path-integrals-intro"],
      blocks: [
        "braids-and-knots-intro",
        "categorical-braiding-intro",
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
        "quantum-weyl-colour-swap-is-lusztig",
        "colour-tube-monodromy-braided",
      ],
    }),
    section({
      title: "Categorical braiding: Hecke quotient and knot eigenbasis",
      label: "sec:categorical-braiding-hecke-eigenbasis",
      blocks: [
        "categorical-braiding-hecke-eigenbasis-intro",
      ],
      subsections: [
        section({
          title: "Markov trace axioms and the bar involution",
          label: "sec:categorical-braiding-hecke-quotient",
          blocks: [
            "hecke-quotient-markov-bar-intro",
            "markov-axioms-primitive",
            "trace-locality-meets-gs-nonlocality",
            "trace-locality-meets-gs-nonlocality-proof",
            "hecke-satisfies-blitvic-hypothesis",
            "hecke-satisfies-blitvic-hypothesis-proof",
            "bar-involution",
            "bar-involution-parity-decomposition",
            "bar-involution-parity-decomposition-proof",
            "phi-b-bar-parity-decomposition",
            "phi-b-bar-parity-decomposition-proof",
          ],
        }),
        section({
          title: "Coxeter exchange and folded-walk jet bounds",
          label: "sec:categorical-braiding-coxeter-folded-walks",
          blocks: [
            "coxeter-folded-walks-intro",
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
          title: "Inductive Markov trace and Borromean character fibres",
          label: "sec:categorical-braiding-markov-trace-nf",
          blocks: [
            "markov-trace-borromean-intro",
            "markov-trace-inductive-limit",
            "trm-hopf-sigma1-sq-closed-form",
            "trm-hopf-sigma1-sq-closed-form-table1-data",
            "trm-hopf-sigma1-sq-closed-form-proof",
            "trm-hopf-sigma1-sq-context",
            "trm-hopf-sigma1-sq-closed-form-table2-data",
            "hecke-log-decomposition-table-data",
            "hecke-algebra-from-braiding",
            "f-bor-borromean-observable",
            "proton-normaliser-kl-coordinate",
            "borromean-word-minimal",
            "borromean-character-fibre",
          ],
        }),
        section({
          title: "Hecke normal form, braid closure, and Temperley--Lieb anisotropy",
          label: "sec:categorical-braiding-closure-xxz",
          blocks: [
            "hecke-closure-xxz-intro",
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
            "closed-braid-connected-sum",
            "connected-sum-multiplicativity",
          ],
        }),
        section({
          title: "The knot eigenbasis",
          label: "sec:categorical-braiding-knot-eigenbasis",
          blocks: [
            "knot-eigenbasis-intro",
            "knot-eigenbasis-complete",
            "knot-eigenbasis-complete-proof",
            "knot-eigenbasis-detection",
            "knot-eigenbasis-spanning",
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
      ],
    }),

    section({
      title: "Trefoil representations, root-of-unity factorisation, and closed-braid geometry",
      label: "sec:closed-braid-geometry",
      renamedFrom: [
        "sec:trefoil-knot",
        "sec:knot-fundamental-groups",
        "sec:quantum-integers-root-of-unity",
      ],
      blocks: [
        "trefoil-knot-intro",
        "knot-fundamental-groups-intro",
        "quantum-integer-steinberg-factorisation",
        "braid-closure-geometry",
        "braid-closure-geometry-proof",
        "braid-closure-sim",
      ],
    }),

    section({
      title: "Quantised enveloping algebra, the $q$-Casimir, and the $R$-matrix",
      label: "sec:enveloping-algebras",
      blocks: [
        "enveloping-algebras-intro",
        "q-casimir",
        "q-casimir-classical-limit",
        "q-casimir-classical-limit-proof",
        "q-casimir-exists",
        "q-casimir-exists-proof",
        "q-casimir-eigenvalue",
        "q-casimir-unique",
        "q-casimir-unique-proof",
        "q-casimir-normalisation",
        "hoefsmit-seminormal-form",
        "hoefsmit-seminormal-form-proof",
        "hoefsmit-ew-cell-content",
        "hoefsmit-ew-cell-content-table1-data",
        "hoefsmit-ew-cell-content-table2-data",
        "feynman-eigenbasis-decomposition",
        "feynman-eigenbasis-decomposition-proof",
        "vertex-is-exceptional-divisor",
        "feynman-trace-collapse",
      ],
    }),
    section({
      title: "Colour-tower recurrences, Kenyon chains, and Coxeter duality",
      label: "sec:colour-tower-kenyon-coxeter",
      blocks: [
        "colour-tower-kenyon-coxeter-intro",
        "colour-tower-ladder",
        "braid-operation-dispersion-table-data",
        "colour-ladder-massive-kenyon-chain",
        "colour-ladder-massive-kenyon-chain-proof",
        "braid-stiffness-damping",
        "braid-stiffness-damping-proof",
        "pontryagin-dual-coxeter-character",
        "pontryagin-dual-coxeter-character-proof",
        "pontryagin-sign-bar-involution",
      ],
    }),

    // ── Lepton–meson parallel ──────────────────────────────────────────
    section({
      title: "Leptons, mesons, and the Hoefsmit Frobenius bridge",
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
      ],
    }),
    section({
      title: "Amphichiral cusp parity, meridian boosts, and meson fusion",
      label: "sec:amphichiral-cusp-meridian-fusion",
      blocks: [
        "amphichiral-cusp-meridian-fusion-intro",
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
      ],
    }),
    section({
      title: "Habiro bar-invariance and figure-eight Reeb rotation",
      label: "sec:habiro-bar-figure-eight-reeb",
      blocks: [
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
        "hecke-curvature-2-cocycle",
        "curvature-rank",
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
        "h3-hecke-idempotents",
        "braid-link-types",
        "complements-folded-alcove-walks-weyl-chambers",
        "bar-involution-cosymmetry-folding-rostov-remark",
        "hecke-curvature-2-cocycle-remark",
        "curvature-rank-remark",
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
        "figure-eight-muon-anchor-reading",
        "shaped-tetrahedra-qsc-and-nonabelian-stokes-complements",
        "vertex-operator-affine-coordinate",
      ],
    }),
  ],
});
