import { chapter, section } from "../../schema/builders";

/**
 * Chapter 9: Knots, Particles, and Confinement.
 *
 * Pure definitional chapter: defines particles as knot configurations,
 * establishes the hadron algebra, derives the knot-particle dictionary,
 * and develops the confinement/shell hierarchy. No mass computation,
 * no nuclear binding optimization — those live in Ch 11 (Nuclear
 * Interactions and Binding) and Ch 13 (Mass Analysis).
 *
 * Dependency role: upstream of both Ch 10 (Eightfold Way — classifies
 * these particles into multiplets) and Ch 13 (Mass Analysis — computes
 * their masses).
 *
 * Split from the former particle-interactions chapter (Phase 1,
 * eightfold-way-chapter-2026-08-03).
 */
export default chapter({
  title: "Knots, Particles, and Confinement",
  label: "chap:knots-particles-confinement",
  sections: [
    // ── §1. Interactions are pairwise ────────────────────────────
    // Scope-fixing opener: the braiding is a binary datum, so every
    // many-body interaction is a word in two-strand crossings, and
    // Yang-Baxter (Reidemeister III) makes that word well defined.
    // Everything downstream in this chapter is a two-strand operator.
    section({
      title: "Interactions are pairwise",
      label: "sec:interactions-are-pairwise",
      blocks: [
        "knotted-particles-history",
        "knots-particles-confinement-chapter-thread",
        "interactions-are-pairwise-intro",
        "pairwise-interaction-decomposition",
        "pairwise-interaction-decomposition-proof",
        "crossing-energy-pair-cancellation",
      ],
    }),

    // ── §2. Nucleon derivation from pair production ──────────────
    // Defines quarks, quark-antiquark production, nucleon construction.
    // crossing-energy + coulomb-charge moved up here from the electroweak
    // triplet group 2026-08-29. The quark blocks invoke the Coulomb charge,
    // and that dependency is Lean-proved rather than decorative
    // (QOU.Braiding.CoulombCharge.value_mirror and
    // mirror_odd_neutral_neutron_forces_zero), so it is declared rather than
    // left implicit in prose. Declaring it alone added two MEDIUM H1 forward
    // refs; moving both definitions here removes those and 18 more. Both stay
    // ahead of the electroweak consumers, so decision 5 of 2026-08-09 (which
    // put them there to stop the electroweak results forward-referencing
    // their own definitions) is preserved: its constraint is an order.
    // `gluon-stabiliser-ledger` was here on landing (2026-08-24) and moved
    // to §12 the same day — see the note there.
    //
    // KEEP EXPLANATORY COMMENTS OUTSIDE THE BLOCK LIST, as here.
    // content-graph-analysis parses this file with regexes, not a TS parser,
    // and harvests the list with a quoted-string pattern. A comment placed
    // INSIDE the list is scanned too: an apostrophe pairs with the next one
    // and captures the text between as a phantom entry, and a closing square
    // bracket truncates the capture. Drafting this note inside the list made
    // the group report 1 real entry instead of 17, then 0, then 17 fake ones
    // that showed up as two spurious H4 findings. run-validate stays green
    // throughout, because the TypeScript is valid either way.
    section({
      title: "Nucleon derivation from pair production",
      label: "sec:nucleon-derivation",
      blocks: [
        "nucleon-derivation-intro",
        "crossing-energy",
        "crossing-energy-crossing-sum",
        "unit-circle-photonic-sector",
        "antiparticle-crossing-reversal",
        "antiparticle-crossing-reversal-proof",
        "crossing-energy-decomposition",
        "crossing-energy-decomposition-proof",
        "coulomb-charge",
        "skein-crossing-asymmetry-prop",
        "skein-crossing-asymmetry",
        "skein-crossing-asymmetry-prop-proof",
        "coulomb-strong-ratio-q-rational",
        "coulomb-strong-ratio-q-rational-proof",
        "hopf-diquark",
        "quark-antiquark-production",
        "nucleon-word-characters",
        "nucleon-word-characters-proof",
        "four-term-pair-nucleon",
        "four-term-pair-nucleon-table2-data",
        "four-term-pair-nucleon-table3-data",
        "confinement-universality",
        "confinement-universality-proof",
        "derived-atom",
        "confinement-layer-operator-selection",
        "nucleon-from-photons-summary",
        "rj-canonical-inner-product",
        "rj-canonical-inner-product-proof",
        "knot-operator-selection",
        "knot-operator-selection-proof",
      ],
    }),

    // ── §3. Hadron algebra and knot factorisation ────────────────
    section({
      title: "Hadron Algebra and Knot Factorisation",
      label: "sec:hadron-algebra",
      blocks: [
        "hadron-algebra-intro",
        "categorical-proton-properties",
        "hadron-exists",
        "hadron-exists-proof",
        "hadron-unique",
        "hadron-unique-proof",
        "localized-hadron",
        "hadron-fibre-embedding",
        "su3-goldstone-cloud-and-unit-tetrahedron-weight",
        "su3-goldstone-cloud-and-unit-tetrahedron-weight-proof",
        "strong-cp-real-q-orientation-and-edm-bounds",
        "strong-cp-real-q-orientation-and-edm-bounds-proof",
      ],
    }),

    // ── §4. Skein generation and particle correspondence ─────────
    section({
      title: "Skein Generation and Particle Correspondence",
      label: "sec:skein-particle-generation",
      blocks: [
        "skein-particle-generation-intro",
        "atomic-braid",
        "atomic-braid-scope",
        "atomic-braid-table1-data",
        "pn-crossing-trace-average",
        "pn-crossing-trace-average-proof",
        "knot-particle-generation",
        "linking-operations",
        "knot-particle-generation-table-data",
        "knot-operator-energy-consumers",
        "circle-modes-miss-atomic-shells",
        "circle-modes-miss-atomic-shells-proof",
      ],
      subsections: [
        section({
          title: "Prime-Knot Particle Dictionary and Schur–Weyl Correspondence",
          label: "sec:knot-particle-dictionary-correspondence",
          blocks: [
            "skein-particle-generation-knot-particle-generation-intro",
            "knot-particle-correspondence",
            "knot-particle-correspondence-proof",
            "knot-particle-dictionary",
            "knot-particle-dictionary-table1-data",
            "knot-particle-dictionary-table2-data",
            "knot-particle-dictionary-table3-data",
            "knot-particle-dictionary-table4-data",
            "linking-number-ladder-figure",
          ],
        }),
        section({
          title: "Electroweak Carriers, Light Baryonic Composites, and the Lepton Braid Ladder",
          label: "sec:electroweak-nuclear-carriers-lepton-ladder",
          blocks: [
            "electroweak-nuclear-carriers-lepton-ladder-intro",
            "nuclide",
            "deuteron",
            "triton",
            "helion",
            "alpha-particle",
            "graviton",
            "lepton-ladder-relation",
            "electron-higgs-conjugation",
            "muon-braid-closure-figure",
            "figure-eight-braid-closure-figure",
            "tau-candidates-braid-closure-figure",
            "tau-excluded-braid-closure-figure",
            "interaction-sector-taxonomy",
            "interaction-sector-em-parity",
            "fusion-process",
            "closed-braid-alexander",
            "closed-braid-alexander-proof",
            "one-variable-alexander-torus-links",
            "one-variable-alexander-torus-links-proof",
            "framed-q-integer-torus-alexander",
            "framed-q-integer-torus-alexander-proof",
            "lepton-ladder-burau-alexander",
            "lepton-ladder-confinement-chirality",
            "cohomological-embedding-hadron-remark",
            "torus-knot-generators-interpretation",
            "weak-vertex-left-projector",
            "weak-vertex-left-projector-proof",
          ],
        }),
      ],
    }),

    // ── §5. Borromean baryons and Reidemeister invariance ─────────
    section({
      title: "Borromean Baryons and Reidemeister Invariance",
      label: "sec:borromean-reidemeister",
      blocks: [
        "borromean-reidemeister-intro",
        "borromean-topological-confinement",
        "brunnian-property-of-borromean",
        "brunnian-property-of-borromean-proof",
        "typed-crossing-operator",
        "nucleon-hecke-element",
        "colour-factor-nucleon-blind",
        "colour-factor-nucleon-blind-proof",
        "nucleon-block-spectral-coordinates",
        "nucleon-block-spectral-coordinates-proof",
        "fermion-boson-knot-link",
        "fermion-boson-knot-link-proof",
        "closure-winding-weight",
        "closure-winding-weight-proof",
        "winding-form",
        "winding-form-proof",
        "winding-eigenforms",
        "winding-eigenforms-proof",
        "fermion-boson-weight",
        "nuclear-spin-parity",
        "nuclear-spin-parity-proof",
        "fermion-boson-knot-link-table-data",
        "shell-transition-knot",
        "shell-transition-knot-table1-data",
        "shell-transition-knot-table2-data",
        "shell-transition-knot-table3-data",
        "proton-borromean-assembly",
        "proton-normaliser-colour-closure",
        "three-scalings-of-the-singlet",
        "three-scalings-of-the-singlet-proof",
        "colour-factor-per-baryon",
        "colour-factor-per-baryon-proof",
        "cp-violation-spectral-form",
        "cp-violation-spectral-form-proof",
        "proton-borromean-assembly-pre-archimedean",
        "proton-borromean-assembly-pre-archimedean-proof",
      ],
    }),

    // ── §6. Confinement level and the cemetery group ──────────────
    section({
      title: "Confinement level and the cemetery group",
      label: "sec:confinement-level",
      blocks: [
        "intro-confinement-level",
        "confinement-level",
        "confinement-local-constancy",
        "confinement-local-constancy-proof",
        "confinement-level-exists",
        "confinement-level-exists-proof",
        "confinement-level-unique",
        "confinement-level-unique-proof",
        "confinement-level-all-braids",
        "confinement-level-all-braids-proof",
        "cemetery-group",
        "crystal-reduction-readings",
        "crystal-reduction-readings-proof",
        "cemetery-group-emergence",
        "cemetery-group-emergence-proof",
      ],
    }),

    // ── §7. Lepton–meson structural parallel ─────────────────────
    section({
      title: "Lepton–meson structural parallel",
      label: "sec:lepton-meson-structural-parallel",
      blocks: [
        "lepton-meson-parallel",
        "lepton-meson-torus-knot-dictionary",
        "lepton-meson-torus-knot-dictionary-comparison",
        "c-equals-bar-iff-all-1dim",
        "c-equals-bar-iff-all-1dim-proof",
        "frobenius-lepton-meson-bridge-interpretation",
        "hoefsmit-binding-amplitude-pion-reading",
        "meson-qcg-fusion-identity-mass-reading",
        "meson-em-sinh-ratio-reading",
        "figure-eight-muon-anchor-reading",
      ],
    }),

    // ── §8. Electroweak and Higgs torus-link triplet ─────────────
    // crossing-energy + coulomb-charge were relocated INTO this group
    // 2026-08-09 (decision 5) so the electroweak-triplet results below would
    // stop forward-referencing their own definitions. They moved again
    // 2026-08-29, further up the chapter to the nucleon group; decision 5
    // constrains the ORDER (crossing-energy, then coulomb-charge, then the
    // electroweak-triplet blocks), and moving them earlier preserves it.
    // spin-involution came from mass-theory sec:lp-dual-jucys-murphy, which
    // keeps the lp-dual-invariance arc and now reads backward for the
    // definition. See the note above the nucleon group for why explanatory
    // comments must stay OUTSIDE the block list.
    section({
      title: "Spin Involution, Far-Commuting Torus Links, and Hoefsmit Electroweak Content",
      label: "sec:electroweak-higgs-torus-link-triplet",
      blocks: [
        "electroweak-higgs-torus-link-triplet-intro",
        "spin-involution",
        "spin-involution-isospin",
        "electroweak-triplet-bring-embedding",
        "electroweak-triplet-far-commuting-minimal",
        "electroweak-triplet-far-commuting-minimal-proof",
        "electroweak-triplet-far-commuting-minimal-scope",
        "even-twist-action-convexity",
        "even-twist-action-convexity-proof",
        "even-twist-action-convexity-reading",
        "torus-knot-genus-four-unique",
        "torus-knot-genus-four-unique-proof",
        "force-carrier-bring-uniqueness",
        "force-carrier-bring-uniqueness-proof",
        "trace-fixing-symmetric-group-action",
        "trace-fixing-symmetric-group-action-proof",
        "electroweak-higgs-torus-link-triplet",
        "three-generations-even-ladder",
        "three-generations-even-ladder-proof",
        "rem-colour-invariant-h1-vanishes",
        "lepton-boson-strand-label",
        "hoefsmit-ew-cell-content-context",
        "hoefsmit-ew-cell-content-table1-data",
        "self-dual-higgs-real-volume",
        "self-dual-higgs-real-volume-reading",
        "self-dual-higgs-real-volume-proof",
      ],
    }),

    section({
      title: "Electroweak Charge-Spin Assignment, Slot Obstructions, and Vacuum Idempotents",
      label: "sec:ew-charge-involution-vacuum-idempotent",
      blocks: [
        "ew-charge-involution-vacuum-idempotent-intro",
        "electroweak-triplet-charge-spin-from-involution",
        "sym2-adjoint-traceless-spin-two",
        "electroweak-triplet-charge-spin-from-involution-proof",
        "electroweak-triplet-charge-spin-from-involution-slot",
        "ew-slot-far-commutation-obstruction",
        "ew-slot-far-commutation-obstruction-proof",
        "ew-slot-far-commutation-obstruction-constraints",
        "electroweak-higgs-torus-link-triplet-table1-data",
        "electroweak-higgs-torus-link-triplet-table2-data",
        "electroweak-higgs-torus-link-triplet-table3-data",
        "electroweak-triplet-carrier-details",
        "higgs-vacuum-residual-idempotent",
        "higgs-bidoublet-vacuum",
        "higgs-doublet-one-strand",
        "higgs-doublet-one-strand-proof",
        "higgs-singlet-adjoint-channels",
        "higgs-singlet-adjoint-channels-proof",
        "higgs-frobenius-nakayama",
        "higgs-frobenius-nakayama-proof",
        "higgs-chiral-difference",
        "higgs-chiral-difference-proof",
        "higgs-field-boson-frobenius-reading",
        "ew-trace-ladder-order",
        "ew-trace-ladder-order-proof",
        "g-action-on-substrate",
        "higgs-vacuum-residual-graviton",
        "g-action-on-substrate-table1-data",
        "g-action-on-substrate-table2-data",
        "unmapped-torus-knots",
        "qem-cartan-line-projection",
        "qem-cartan-line-projection-proof",
      ],
    }),

    // ── §9. Confined particles and shells ─────────────────────────
    section({
      title: "Confined Particles, Collision Gaps, and Dirichlet Separation",
      label: "sec:confined-particles-shells",
      blocks: [
        "intro-confined-particles-shells",
        "confined-particle",
        "confined-particle-examples",
        "collision-transition",
        "collision-gap-threshold",
        "collision-gap-threshold-proof",
        "collision-no-metastability",
        "collision-no-metastability-proof",
        "collision-lagrangian-height",
        "collision-augmented-dirichlet-separation",
        "collision-augmented-dirichlet-separation-proof",
        "collision-augmented-dirichlet-numerics",
        "collision-fusion-bond-gaps",
        "collision-fusion-bond-gaps-proof",
        "tait-cap-upper-bound",
        "tait-cap-upper-bound-proof",
      ],
    }),

    section({
      title: "The Confinement Category, Shell-Dressed Atoms, and Photon-Pair $q$-Normals",
      label: "sec:confinement-category-shell-dressing-qnormal",
      blocks: [
        "confinement-category-shell-dressing-qnormal-intro",
        "confinement-category",
        "confinement-category-invertibility",
        "confinement-category-markov-functor",
        "confinement-category-atomic-chain",
        "dressed-particle",
        "dressed-particle-examples",
        "dressed-particle-properties",
        "photon-pair-transfer",
        "photon-pair-cubic",
        "photon-pair-cubic-proof",
        "q-normal",
        "q-normal-perpendicular",
        "q-normal-perpendicular-proof",
        "photon-pair-polygon",
      ],
    }),

    // ── §10. Atom and isotope words ────────────────────────────────
    section({
      title: "Atom and isotope words",
      label: "sec:atom-isotope-words",
      blocks: [
        "intro-atom-isotope-words",
        "atom-word-remark",
        "atom-word-exists",
        "inter-nucleon-channel-color-tube",
        "atom-word-exists-proof",
        "atom-word-unique",
        "atom-word-unique-proof",
        "isotope-word-properties",
        "isotope-word-equivalence",
        "isotope-word-equivalence-proof",
        "atomic-mass-gb-nf",
        // Relocated from braids-and-knots sec:knot-fundamental-groups
        // 2026-08-09 (decision 5), where it had landed as a 2026-07-12
        // Ledger §5 orphan integration. The conjecture is stated over
        // isotopes (Z, N), so it belongs after the isotope-word arc and
        // before the stability arc; its dep def:atom-word is at the head of
        // this section, so the edge is now backward and intra-chapter.
        "jsj-decomposition-linearity",
        "stable-atom-properties",
        "stable-atom-decidable",
        "stable-atom-decidable-proof",
        "unstable-atom",
      ],
    }),

    // ── §11. Magic shells and the κ coupling ──────────────────────
    section({
      title: "Magic shells and the $\\\\kappa$ coupling",
      label: "sec:magic-shells",
      blocks: [
        "intro-magic-shells",
        "ilp-solution-count-unwrap",
        "shell-schur-weyl-self-duality",
        "shell-schur-weyl-self-duality-proof",
        "shell-schur-weyl-self-duality-interpretation",
        "compound-beta-shell-calibration",
        "compound-beta-shell-calibration-key-distinction",
        "three-calibration-discipline",
        "compound-beta-shell-calibration-interpretation",
        "compound-beta-shell-calibration-table3-data",
        "compound-beta-shell-calibration-table2-data",
        "compound-beta-shell-calibration-table1-data",
        "magic-shell-coupling-kappa",
        "magic-shell-coupling-kappa-remark",
        "magic-shell-coupling-kappa-table-data",
      ],
    }),

    // ── §12. Categorical neutron and meson (proton def + properties moved
    // to sec:hadron-algebra after def:hadron, reading-order drain L4
    // 2026-11-21: prf:hadron-exists uses the proton as its witness) ──
    // The definitional blocks from the former orphan-reconnect section.
    // Structural definitions of composite hadrons: their categorical
    // construction and Reidemeister-invariant properties.
    section({
      title: "Categorical neutron and meson",
      label: "sec:categorical-hadrons",
      blocks: [
        "categorical-hadrons-intro",
        "lepton-number-categorical",
        "gluon-stabiliser-ledger",
        "gluon-candidate-trace-order",
        "gluon-candidate-trace-order-proof",
        "categorical-neutron-properties",
        "half-writhe-not-electric-charge",
        "meson-scale-independence",
        "meson-scale-independence-calibration",
        "meson-scale-independence-proof",
        "pion-mass-hyperbolic-threshold",
        "gamma-gamma-endpoint-selection",
        "gamma-gamma-endpoint-selection-proof",
        "live-blocks-audible",
        "twist-block-constraints",
        "classical-closure-order",
      ],
    }),

    section({
      title: "Torus Links, Crossing Coefficients, and Composite Stability",
      label: "sec:torus-link-crossing-coefficients-stability",
      blocks: [
        "chebyshev-torus-coefficients",
        "torus-link-t2n-genus",
        "torus-link-t2n-genus-proof",
        "torus-hopf-stability",
        "torus-hopf-stability-proof",
        "two-component-seifert-orbital-and-spin-stats",
        "two-component-seifert-orbital-and-spin-stats-proof",
        "forces-as-double-braid-channels-table-data",
      ],
    }),
    section({
      title: "Задачи: Hecke elements and normal form of the proton and neutron",
      label: "sec:kpc-zadachi",
      blocks: [
        "kpc-zadachi-intro",
        "nucleon-hecke-element-examples",
        "nucleon-hecke-element-normal-form",
        "hadron-proton-example",
      ],
    }),

    section({
      title: "Notes et remarques: quarks, hadrons and binding knots",
      label: "sec:kpc-complements",
      blocks: [
        "kpc-complements-intro",
        "two-particle-sufficiency",
        "up-quark-properties",
        "down-quark-properties",
        "breit-wheeler-pair-production",
        "breit-wheeler-positron-amplitude",
        "quark-antiquark-production-reduction",
        "derived-atom-normal-form",
        "hadron-interpretation",
        "hadron-operations",
        "knot-factorization",
        "hadron-fibre-embedding-remark",
        "knot-particle-generation-consequences",
        "knot-particle-generation-interpretation",
        "knot-particle-correspondence-hadron-reading",
        "binding-knots-visual-inventory",
        "binding-knots-visual-inventory-table2-data",
        "binding-knots-visual-inventory-table1-data",
        "typed-crossing-operator-motivation",
        "colour-factor-nucleon-blind-remark",
        "nucleon-block-spectral-coordinates-remark",
        "shell-transition-knot-interpretation",
        "confinement-level-properties",
        "confinement-level-unique-local-constancy",
        "cemetery-group-remark",
        "lepton-seifert-cutoff-and-boson-bar-plancherel-order",
        "lepton-seifert-cutoff-and-boson-bar-plancherel-order-proof",
        "borromean-pure-braid-uniqueness-and-neutron-orientation",
        "borromean-pure-braid-uniqueness-and-neutron-orientation-proof",
        "ontological-agnosticism",
        "torus-knot-prime-powers",
        "force-knot-identification",
      ],
    }),
  ],
});
