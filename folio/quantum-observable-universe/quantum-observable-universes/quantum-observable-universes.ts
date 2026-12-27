import { chapter, section } from "../../schema/builders";

/**
 * Chapter 2: Quantum Observable Universes.
 *
 * Opens with the Quantum Observable Universe (QOU) axioms — adding
 * observability, measurability, and the volume constraint to the QU
 * of Chapter 1.  This unlocks SU(2) emergence, the Reeb vector field,
 * weight decompositions, substrate deformation, the categorical action,
 * particles, instantons, and q-deformed operators.
 *
 * The elaboration material (TQFT context, q-jacobiator, physical
 * elaborations, categorical lifting) follows the core development.
 */
export default chapter({
  title: "Quantum Observable Universes",
  label: "chap:qou",
  sections: [
    // ── The QOU axiom ─────────────────────────────────────────────────
    section({
      title: "The Quantum Observable Universe",
      label: "sec:qou-definition",
      blocks: [
        "qou-definition-intro",
        "quantum-observable-universes-chapter-thread",
        "quantum-observable-universe",
        "observability-duality-degree-one-remark",
        "braiding-induced-ordering",
        "braiding-induced-ordering-proof",
        "crossing-application-chains",
        "crossing-application-chains-proof",
        "frobenius-integration",
        "yekutieli-stokes-remark",
        "qou-su2",
      ],
    }),

    // ── Emergence from observability ──────────────────────────────────
    section({
      title: "Emergence from observability",
      label: "sec:emergence",
      blocks: [
        "emergence-intro",
      ],
      // Over-weight split (P4): 21-block emergence section into 3
      // reading-order sub-arcs. Order preserved; parent keeps the intro.
      subsections: [
        section({
          title: "Volume from rigidity",
          label: "sec:emergence-volume-rigidity",
          blocks: [
            "emergence-volume-rigidity-intro",
        "fibre-polynomial-growth",
        "fibre-preserves-fpdim",
            "volume-from-rigidity",
            "volume-from-rigidity-proof",
            "su2-emergence",
            "su2-emergence-volume-determinant",
            "su2-emergence-volume-determinant-proof",
            "su2-emergence-dagger-unitarity",
            "su2-emergence-dagger-unitarity-proof",
            "su2-emergence-proof",
          ],
        }),
        section({
          title: "The aether deformation parameter",
          label: "sec:aether-parameter",
          renamedFrom: ["sec:substrate-parameter"],
          blocks: [
        "aether-parameter-intro",
            "q-integers-over-vacuum-ring",
            "aether-horizontal-vertical-operator",
            "aether-horizontal-vertical-operator-proof",
            "vacuum-ring-sqrt-q-criterion",
            "vacuum-ring-sqrt-q-criterion-proof",
            "vacuum-ring-sqrt-q",
            "vacuum-ring-sqrt-q-proof",
          ],
        }),
        section({
          title: "Spin labels",
          label: "sec:emergence-spin-labels",
          blocks: [
            "emergence-spin-labels-intro",
            "spin-labels",
            "spin-labels-proof",
            "spin-labels-su2",
            "su2-clebsch-gordan",
            "spin-half-representation",
          ],
        }),
      ],
    }),

    // ── Maximal torus and weight decomposition ────────────────────────
    section({
      title: "Maximal torus and weight decomposition",
      label: "sec:weight-decomposition",
      blocks: [
        "weight-decomposition-intro",
        "maximal-torus",
        "maximal-torus-su2",
        "weight-decomposition",
        "weight-decomposition-exists",
        "weight-decomposition-exists-proof",
        "weight-decomposition-su2",
      ],
    }),

    // ── Vectors, Schur–Weyl duality, PawLei basis ────────────────────────────────
    section({
      title: "Vectors, Schur--Weyl duality, and the PawLei basis",
      label: "sec:vectors-hadrons",
      blocks: [
        "vectors-hadrons-intro",
        "quantum-schur-weyl-duality",
        "quantum-schur-weyl-duality-proof",
        "temperley-lieb-comodule-maps",
        "temperley-lieb-comodule-maps-proof",
        "weyl-module-dimension",
        "weyl-module-dimension-proof",
        "adjoint-trace",
        "pawlowski-leitner-basis",
        "pawlowski-leitner-basis-proof",
        "pawlowski-leitner-inner-product",
        "pawlowski-leitner-inner-product-proof",
      ],
    }),

    // ── Differential structures ───────────────────────────────────────
    // Detangler P1 split (2026-05-23): the 20-block
    // sec:differential-structures was split into the categorical
    // Reeb construction + fibre-adjoint involution machinery.
    section({
      title: "Differential structures: categorical Reeb",
      label: "sec:differential-structures-reeb",
      blocks: [
        "differential-structures-intro",
        "categorical-reeb",
        "categorical-reeb-exists",
        "categorical-reeb-unique",
        "reeb-su2",
        "projective-line-object",
        "contact-affine-chart",
      ],
    }),
    section({
      title: "Differential structures: fibre-adjoint involution",
      label: "sec:differential-structures-fiber-adjoint",
      blocks: [
        "differential-structures-fiber-adjoint-intro",
        "fibre-functor-atlas",
        "fibre-functor-atlas-proof",
        "two-fibre-functors",
        "two-fibre-functors-proof",
        "fibre-functor-gerbe",
        "fibre-functor-gerbe-proof",
        "fiber-adjoint-involution",
        "fai-projector-coadjoint-orbit",
        "fai-projector-coadjoint-orbit-proof",
        "fai-projector-coadjoint-orbit-full",
        "fai-projector-coadjoint-orbit-full-proof",
        "fiber-adjoint-involution-proof",
        "fiber-adjoint-orbit-observability",
        "fiber-adjoint-orbit-observability-proof",
      ],
    }),

    // ── Substrate parameter ───────────────────────────────────────────
    section({
      title: "Braiding eigenvalues and the aether deformation parameter",
      // The label sec:aether-parameter moved with def:aether-parameter to
      // Chapter 1 (reading-order drain, owner card 2026-12-14).
      label: "sec:aether-braiding-eigenvalues",
      blocks: [
        "substrate-parameter-intro",
        "braiding-hecke-relation",
        "braiding-hecke-relation-proof",
        "spectral-chart-correspondence",
        "spectral-chart-correspondence-proof",
        "quantum-su2",
        "tannaka-krein-reconstruction",
        "tannaka-krein-reconstruction-proof",
        "tannaka-krein-equivalence",
        "tannaka-krein-equivalence-proof",
        "hilbert-series-vertex-weight",
        "fundamental-object-simple",
        "fundamental-object-simple-proof",
        "kauffman-crossing",
        "kauffman-crossing-proof",
        "q-chiral-root-of-vacuum-loop",
        "vacuum-loop-extension",
        "vacuum-loop-extension-proof",
        "tl-braiding-quadratic",
        "tl-braiding-quadratic-proof",
        "component-chirality-gluing",
        "component-chirality-gluing-proof",
        "causal-chirality-sheaf",
        "causal-chirality-sheaf-proof",
        "chirality-pullback",
        "chirality-pullback-proof",
        "q-gaussian-obstruction-at-q0",
        "q-gaussian-obstruction-at-q0-proof",
        "substrate-line-bundle",
        "substrate-line-bundle-remark",
        "observability-q-independent",
        "observability-q-independent-proof",
      ],
    }),
    section({
      title: "Counting-ring transcription and parameter uniqueness",
      label: "sec:aether-transcription-uniqueness",
      blocks: [
        "aether-transcription-uniqueness-intro",
        "ontological-transcription-counting-ring",
        "ontological-transcription-counting-ring-proof",
        "substrate-parameter-exists",
        "substrate-parameter-exists-proof",
        "substrate-parameter-exists-interpolation",
        "substrate-parameter-unique",
        "substrate-parameter-unique-proof",
      ],
    }),
    section({
      title: "Quantum gauge group, $q$-steps, and the exceptional divisor",
      label: "sec:quantum-gauge-group-exceptional-divisor",
      blocks: [
        "quantum-universe-explication",
        "quantum-gauge-group",
        "symplectic-equals-special-linear-rank-two",
        "symplectic-equals-special-linear-rank-two-proof",
        "oq-su2-pbw-basis",
        "oq-su2-pbw-basis-proof",
        "oq-su2-hopf-bijective-antipode",
        "oq-su2-hopf-bijective-antipode-proof",
        "oq-su2-star-bialgebra",
        "oq-su2-star-bialgebra-proof",
        "quantum-gauge-group-maximal-torus",
        "quantum-gauge-group-maximal-torus-proof",
        "haar-modular-automorphism-pivotal",
        "haar-modular-automorphism-pivotal-proof",
        "oq-su2-haar-functional",
        "oq-su2-haar-functional-proof",
        "oq-su2-haar-bi-invariance",
        "oq-su2-haar-bi-invariance-proof",
        "oq-su2-cosemisimple-averaging",
        "oq-su2-cosemisimple-averaging-proof",
        "oq-su2-haar-positive",
        "oq-su2-haar-positive-proof",
        "transcription-fibre-rank-two",
        "transcription-fibre-rank-two-proof",
        "fusion-rule-semisimple",
        "fusion-rule-semisimple-proof",
        "fusion-from-simple-fundamental-object",
        "fusion-from-simple-fundamental-object-proof",
        "kauffman-fusion",
        "kauffman-fusion-proof",
        "crossing-from-loop-value",
        "crossing-from-loop-value-proof",
        "fibre-functors-from-forms",
        "fibre-functors-from-forms-proof",
        "channel-ranks",
        "channel-ranks-proof",
        "strands-are-planar",
        "strands-are-planar-proof",
        "planar-bounds-sharp",
        "planar-bounds-sharp-proof",
        "maps-between-strands-basis",
        "maps-between-strands-basis-proof",
        "quantum-quotient-fusion",
        "quantum-quotient-fusion-proof",
        "first-step-causal-glide-and-spiroid-opening",
        "first-step-causal-glide-and-spiroid-opening-proof",
        "q-hodge-star",
        "exceptional-divisor",
        "commutative-qou",
        "u1-equivariant-reduction",
        "u1-equivariant-reduction-proof",
        "categorical-reeb-derivation",
        "reeb-thermal-circle",
        "reeb-charge-circle",
        "categorical-q-lie-bracket",
        "q-lie-bracket",
        "q-reeb-vector-field",
        "reeb-bundle",
        "projective-line-su2",
      ],
    }),

    // ── Braiding, the Jones–Markov trace and the vertex operator ─────
    // Owner ruling 2026-12-10: the vertex operator sits right after the
    // fibre-rank-two (C^2) step, with the braid group, U_q(su2), its
    // R-matrix and the Jones–Markov trace it needs hoisted ahead of it
    // from braids-and-knots (labels unchanged).
    section({
      title: "Braiding, the Jones--Markov trace and the vertex operator",
      label: "sec:braiding-markov-vertex-operator",
      blocks: [
        "braiding-markov-vertex-operator-intro",
        "braid-group",
        "braid-action-tensor",
        "braid-action-tensor-proof",
        "su2-basis",
        "su2-generators",
        "braid-twist-flip",
        "r-matrix-braiding-structure",
        "r-matrix-braiding-structure-proof",
        "r-matrix-braiding",
        "markov-trace-ring-level",
        "markov-trace-ring-level-proof",
        "markov-trace-ring-level-unique",
        "markov-trace-ring-level-unique-proof",
        "markov-axioms-primitive",
        "jones-markov-trace",
        "jones-markov-trace-proof",
        "vertex-operator",
        "vertex-operator-modes",
      ],
    }),

    // ── Existence of a quantum observable universe ───────────────────
    // Moved here from sec:qou-definition (reading-order drain L4,
    // 2026-11-21): the existence proof exhibits Rep(U_q(g)) with O_q(G),
    // so it follows sec:aether-braiding-eigenvalues, where q is extracted
    // from the braiding (q itself is defined in Chapter 1, sec:aether-parameter).
    section({
      title: "Existence of a quantum observable universe",
      label: "sec:qou-existence",
      blocks: [
        "qou-existence-intro",
        "qou-exists-axiom-1",
        "qou-exists-axiom-1-proof",
        "qou-exists-axiom-2",
        "qou-exists-axiom-2-proof",
        "qou-exists-axiom-3",
        "qou-exists-axiom-3-proof",
        "qou-exists-axiom-4",
        "qou-exists-axiom-4-proof",
        "quantum-volume-form",
        "quantum-volume-form-proof",
        "quantum-observable-universe-exists",
        "quantum-observable-universe-exists-proof",
        "universe-with-given-loop-value",
        "universe-with-given-loop-value-proof",
        "positive-trace-real-parameter",
        "positive-trace-real-parameter-proof",
      ],
    }),

    // ── Heisenberg commutator ────────────────────────────────────────
    // Relocated from models-of-qous/sec:categorical-differential-bridge
    // per Phase 3 of chapter-restructure-2026-05-25. The Heisenberg
    // commutator emerges from QOU's fibre structure (uses
    // def:quantum-planck-constant defined in this chapter); it's a
    // QOU-level result, not a "model" of QOUs.
    section({
      title: "Heisenberg commutator",
      label: "sec:heisenberg-commutator",
      blocks: [
        "intro-heisenberg-commutator",
        "q-deformed-commutator",
        "heisenberg-commutator-prop",
        "heisenberg-commutator-prop-proof",
      ],
    }),

    // ── Algebraic substrate and the Reeb derivation ──────────────────
    // Absorbed from former `algebraic-substrate / sec:algebraic-layer-reeb`
    // (now dissolved). These 12 blocks deepen the substrate parameter
    // into the Frobenius--Hopf substrate, Reeb derivation, and Brings
    // coordinate ring — content that is genuinely foundational and
    // referenced from braids, fluid, info-theory, QOU itself.
    section({
      title: "The algebraic layer and the Reeb derivation",
      label: "sec:algebraic-layer-reeb",
      renamedFrom: ["sec:algebraic-substrate-reeb"],
      blocks: [
        "substrate-preamble",
        "brings-coordinate-ring",
        "categorical-reeb-brings",
        "substrate-parameter-planck",
        "rigid-dualizing-complex",
        "substrate-self-duality",
        "substrate-self-duality-proof",
        "dual-rigid-bimodule",
        "dual-rigid-bimodule-proof",
        "rigid-dualizing-oq-su2",
        "rigid-dualizing-oq-su2-proof",
        "rigid-dualizing-examples",
        "rigid-dualizing-examples-proof",
        "rees-rigid-dual",
        "rees-rigid-dual-proof",
        "graded-dualizing-complexes",
        "balanced-dualizing-rigid",
        "balanced-dualizing-rigid-proof",
        "rees-dualizing-complex",
        "rees-dualizing-complex-proof",
        "van-den-bergh-duality-oq-su2",
        "van-den-bergh-duality-oq-su2-proof",
        "reeb-epsilon",
        "reeb-epsilon-remark",
        "q-from-epsilon",
        "q-from-epsilon-remark",
        "adelic-reeb-restricted-product",
        "adelic-reeb-restricted-product-proof",
        "adelic-tate-squeeze",
      ],
    }),

    // ── Quick examples of QOU realisations ────────────────────────────
    section({
      title: "Examples of quantum observable universes",
      label: "sec:qou-examples",
      blocks: [
        "archimedean-intro",
        "c-quantum-universe",
        "notation-special-cases",
        "c-quantum-observable-universe",
      ],
    }),

    // ── Categorical action ────────────────────────────────────────────
    section({
      title: "Uniqueness of the Dirac operator",
      label: "sec:categorical-dirac-operator",
      blocks: [
        "categorical-dirac-operator-intro",
        "categorical-dirac-operator-unique",
        "categorical-dirac-operator-unique-proof",
        "rieffel-metric-quotient-faithfulness",
      ],
    }),

    section({
      title: "Uniqueness of the Lagrangian",
      label: "sec:categorical-lagrangian",
      blocks: [
        "categorical-lagrangian-intro",
        "categorical-lagrangian-unique",
        "categorical-lagrangian-unique-proof",
      ],
    }),

    section({
      title: "Categorical action",
      label: "sec:categorical-action",
      blocks: [
        "categorical-action-intro",
        "categorical-action",
        "categorical-action-exists",
        "categorical-action-exists-proof",
        "categorical-action-unique",
        "categorical-action-unique-proof",
        "categorical-action-notation",
        "dirac-power-expansion",
        "dirac-power-expansion-proof",
        "qou-canonical-action",
        "qou-canonical-action-proof",
        "qou-canonical-action-scale",
        "qou-canonical-action-scale-proof",
        "categorical-hamiltonian",
        "gauge-action-groupoid",
        "woronowicz-3d-kostant-quillen-bismut-spinor",
        "woronowicz-3d-kostant-quillen-bismut-spinor-proof",
        "woronowicz-3d-laurent-torus-spinor",
      ],
    }),

    section({
      title: "Variational equations and wavefronts",
      label: "sec:variational-equations",
      blocks: [
        "variational-equations-intro",
        "palatini-trace-reversal",
        "variational-equations",
        "variational-equations-proof",
        "quadratic-action-pairings",
        "quadratic-action-pairings-proof",
        "pure-gauge-pairing-zero-modes",
        "pure-gauge-pairing-zero-modes-proof",
        "variational-einstein-yang-mills",
      ],
    }),

    // ── Particles ─────────────────────────────────────────────────────
    section({
      title: "Harmonic particle states and categorical points",
      label: "sec:particles",
      blocks: [
        "particles-intro",
        "q-harmonic-form",
        "fermion-boson-decomposition",
        "categorical-point",
        "categorical-point-explication",
      ],
    }),
    section({
      title: "Observation curvature and the observer coend colimit",
      label: "sec:observation-observer-colimit",
      blocks: [
        "observation-observer-colimit-intro",
        "observation",
        "observation-photon-probe",
        "observation-closure-reading",
        "observation-energy",
        "observation-energy-proof",
        "two-observer-parallelogram",
        "germ-commutator-q-curvature",
        "germ-commutator-q-curvature-proof",
        "germ-commutator-q-curvature-conjecture",
        "q-harmonic-flow",
        "filtered-dynamical-slice",
        "augustine-confessions-epigraph",
        "aether-as-observer-colimit",
        "aether-as-observer-colimit-proof",
        "internal-coend-reflection-equation-algebra",
        "aether-coend-growth-and-tl-trace",
        "aether-coend-growth-and-tl-trace-proof",
        "vacuum-restriction-braided",
        "vacuum-restriction-braided-proof",
        "transparency-does-not-give-restriction",
      ],
    }),

    // ── Geometric interpretations ─────────────────────────────────────
    section({
      title: "Geometric interpretations",
      label: "sec:geometric-interpretations",
      blocks: [
        "geometric-interpretations-intro",
        "q-codifferential-formula-prop",
        "q-codifferential-formula-prop-proof",
        "q-codifferential-formula",
        "q-laplacian-expansion",
        "q-laplacian-spectral-tower",
        "q-laplacian-spectral-tower-proof",
        "hodge-laplacian-relation",
        "dolbeault-twist-cancellation",
      ],
    }),

    // ── Instanton and self-duality ────────────────────────────────────
    section({
      title: "Categorical instanton and self-duality",
      label: "sec:instanton",
      blocks: [
        "instanton-intro",
        "categorical-instanton",
        "categorical-instanton-exists",
        "categorical-instanton-exists-proof",
        "categorical-instanton-bpst",
        "categorical-irreducible",
        "categorical-irreducible-proof",
        "categorical-self-duality",
        "categorical-self-duality-proof",
        "hopf-non-cocommutativity",
      ],
    }),

    // ── Non-vanishing of d_q^2 ────────────────────────────────────────
    section({
      title: "Non-vanishing of $d_q^2$",
      label: "sec:dq-squared",
      blocks: [
        "dq-squared-intro",
        "categorical-dq-squared-horizontal",
        "categorical-dq-squared-horizontal-proof",
        "categorical-dq-squared-curvature",
        "categorical-dq-squared-curvature-proof",
        "categorical-q-connection-gauge-inheritance",
        "categorical-q-connection-gauge-inheritance-proof",
      ],
    }),

    // ── q-Deformed operators ──────────────────────────────────────────
    section({
      title: "$q$-Deformed operators",
      label: "sec:q-deformed-operators",
      blocks: [
        "q-deformed-operators-intro",
        "q-reeb-flow",
        "substrate-radial-coordinate",
        "substrate-radial-coordinate-proof",
      ],
    }),

    // ── q-Harmonic analysis: heat equation, Laplace, Fourier ─────────
    // ── q-Harmonic analysis (P4 split 2026-05-19): the 38-block
    //    sec:q-harmonic-analysis is split into three topical sub-
    //    sections matching the three transform families. The existing
    //    sec:q-harmonic-analysis-intro stays at the top of A and
    //    previews all three sub-sections as an umbrella narrative.
    section({
      title: "Linear $q$-transforms: heat, Laplace, Fourier",
      label: "sec:q-linear-transforms",
      blocks: [
        "q-harmonic-analysis-intro",
        "q-heat-equation",
        "q-heat-equation-exists",
        "q-heat-equation-unique",
        "categorical-laplace-transform",
        "categorical-laplace-transform-exists",
        "categorical-laplace-transform-exists-proof",
        "categorical-laplace-monoidal",
        "categorical-laplace-transform-unique",
        "categorical-fourier-transform",
        "categorical-fourier-transform-exists",
        "categorical-fourier-peter-weyl",
        "categorical-fourier-transform-unique",
      ],
    }),

    // ── q-Resolvent and categorical Wick rotation ────────────────────
    section({
      title: "$q$-Resolvent and categorical Wick rotation",
      label: "sec:q-resolvent-wick",
      blocks: [
        "intro-q-resolvent-wick",
        "q-resolvent",
        "q-resolvent-exists",
        "q-resolvent-exists-proof",
        "q-resolvent-unique",
        "q-resolvent-unique-proof",
        "spectral-duality-and-cleared-clark-saddles",
        "spectral-duality-and-cleared-clark-saddles-proof",
        "laplace-fourier-wick-rotation",
        "categorical-wick-rotation",
        "categorical-wick-rotation-proof",
        "q-exp-entire",
        "q-exp-entire-proof",
        "beta-eq-ln-q-dictionary",
        "beta-eq-ln-q-dictionary-proof",
      ],
    }),

    // ── q-Exponential, logarithm, and dilogarithm ────────────────────
    // Detangler P2 split (2026-05-23): the 19-block
    // sec:q-special-functions was split into exp+log + dilog.
    section({
      title: "Jackson $q$-Bessel contiguity",
      label: "sec:q-special-functions-exp-log",
      blocks: [
        "intro-q-special-functions",
        "jackson-q-bessel-contiguity-recurrence",
        "jackson-q-bessel-contiguity",
      ],
    }),
    section({
      title: "$q$-Dilogarithm",
      label: "sec:q-special-functions-dilog",
      blocks: [
        "q-special-functions-dilog-intro",
        "q-dilogarithm",
        "q-dilogarithm-pentagon-associator",
        "q-dilog-habiro-ring",
        "q-dilogarithm-exists",
        "q-dilogarithm-exists-proof",
        "five-term-not-rank-one",
        "five-term-not-rank-one-proof",
        "formal-q-exponential-psi",
        "formal-q-exponential-psi-proof",
        "dilog-pentagon-is-associator",
        "generating-functions-solve-reeb-flow",
        "pre-archimedean-figure-eight-bloch-class",
        "pre-archimedean-five-two-bloch-class",
        "five-two-four-ideal-tetrahedra",
        "five-two-four-ideal-tetrahedra-proof",
        "five-two-triangulation-classes-agree",
        "pre-archimedean-pretzel-237-bloch-class",
      ],
    }),

    // ── Braiding conventions: eigenvalue labelling, ribbon, orientation ─
    // Held out of the core definition sections (sec:qou-definition,
    // sec:aether-parameter) so the convention/elaboration content does
    // not pollute the QU/QOU axiomatic statements.
    section({
      title: "Braiding conventions: eigenvalue labelling, ribbon, orientation",
      label: "sec:braiding-conventions",
      blocks: [
        "braiding-conventions-intro",
        "braiding-unit-circle-convention",
        "i-as-braiding-orientation",
        "affine-chart-origin-of-i-and-q",
        "reeb-u1-chart-swap",
        "reeb-u1-chart-swap-proof",
        "categorical-coordinate-ring",
        "categorical-coordinate-ring-proof",
        "categorical-chart-transition-semidirect",
        "categorical-chart-transition-semidirect-proof",
      ],
    }),

    // ── Elaboration: categorical and analytic foundations ──────────────
    section({
      title: "Elaboration: categorical context",
      label: "sec:elaboration-intro",
      blocks: [
        "quantum-observable-universes-intro",
        "vanishing-explication",
        "quantum-flatness",
        "self-dual-2group",
        "emergence-to-quantum-flat",
        "emergence-to-quantum-flat-proof",
      ],
    }),

    section({
      title: "Non-vanishing of $d_q^2$ and the $q$-jacobiator",
      label: "sec:dq-squared-elaboration",
      blocks: [
        "dq-squared-elaboration-intro",
        "dq-squared",
        "dq-squared-proof",
        "q-jacobiator",
        "q-jacobiator-proof",
      ],
    }),

    section({
      title: "Physical elaborations",
      label: "sec:physical-elaborations",
      blocks: [
        "physical-elaborations-intro",
        "linearisation-convention",
        "outro-quantum-observable-universes",
      ],
    }),

    // ── Orbital space from normal bundle ──────────────────────────────
    // NOTE (R1): sec:orbital-space and sec:fivefold-symmetry moved to
    // archimedean-universe (§5/§6) because their blocks forward-reference
    // Reidemeister invariance (braids-and-knots) and shell/skein content
    // (archimedean-universe). They belong in the Descartes chapter.
    section({
      title: "Задачи: $\\mathrm{SU}(2)$ and Bring's surface as QOUs",
      label: "sec:qou-zadachi",
      blocks: [
        "qou-zadachi-intro",
        "frobenius-su2",
        "dagger-su2",
        "su2-volume-from-rigidity",
        "su2-emergence-example",
        "weight-decomposition-def-su2",
        "fiber-adjoint-su2",
        "connection-su2",
        "substrate-parameter-su2",
        "substrate-parameter-brings",
        "su2-characters-and-quantum-dimension",
        "categorical-reeb-derivation-su2",
        "rigid-dualizing-brings",
        "rieffel-quotient-temperley-lieb",
        "categorical-action-notation-su2",
        "categorical-point-su2",
        "truncated-jet-observer-coend-example",
        "q-ext-deriv",
        "q-connection",
        "q-parallel-transport-figure",
        "q-parallel-transport-sim",
        "q-torsion-leaf",
      ],
    }),
    section({
      title: "Compléments sur le flot de Reeb: Complements on the Reeb Flow",
      label: "sec:qou-complements-axioms",
      blocks: [
        "qou-complements-axioms-intro",
        "quantum-observable-universe-remark",
        "qou-axioms-physical-reading",
        "braiding-induced-ordering-interpretation",
        "no-goedel-closed-chains-remark",
        "fibre-functor-rigidity",
        "base-field-independence",
        "maximal-torus-remark",
        "reeb-physical",
        "pawlowski-leitner-basis-construction",
        "pawlowski-leitner-inner-product-interpretation",
        "projective-line-object-remark",
        "contact-affine-chart-remark",
        "fibre-functor-atlas-affine-charts",
        "substrate-parameter-limits-and-lusztig",
        "substrate-parameter-unique-field",
        "quantum-gauge-group-remark",
        "oq-su2-twisted-derivation-relations",
        "oq-su2-twisted-derivation-relations-proof",
        "oq-su2-cartan-functional-unique",
        "oq-su2-cartan-functional-unique-proof",
        "oq-su2-points-jump-at-one",
        "oq-su2-points-jump-at-one-proof",
        "two-layer-pre-vs-post-tau-readout",
        "planck-limits",
        "q-hodge-star-remark",
        "commutative-qou-remark",
        "heisenberg-commutator",
        "frobenius-hopf-substrate-remark",
        "hecke-action-bring-cone",
        "hecke-action-bring-cone-proof",
        "brings-coordinate-ring-remark",
        "substrate-parameter-planck-remark",
        "substrate-line-bundle-base-not-fibre",
        "reeb-bundle-remark",
      ],
    }),
    section({
      title: "Compléments sur l'opérateur de Dirac: Complements on the Dirac Operator",
      label: "sec:qou-complements-calculus",
      blocks: [
        "qou-complements-calculus-intro",
        "categorical-reeb-derivation-remark",
        "reeb-flow-bridge",
        "reeb-contact-universal-computer",
        "substrate-self-duality-physical",
        "archimedean-realisations",
        "categorical-dirac-operator-remark",
        "braiding-dirac-transcription-remark",
        "twist-symmetric-power",
        "twist-symmetric-power-proof",
        "twist-casimir-origin-remark",
        "categorical-lagrangian-remark",
        "categorical-action-remark",
        "degree-max-plus-homomorphism",
        "degree-max-plus-homomorphism-proof",
        "dequantised-action",
        "dequantised-action-max-plus",
        "least-action-principle",
        "max-plus-composition",
        "max-plus-composition-proof",
        "positive-word-degree",
        "positive-word-degree-proof",
        "photon-electron-minimal-pair",
        "photon-electron-minimal-pair-proof",
        "photon-vertex-least-action",
        "photon-vertex-least-action-proof",
        "least-action-families",
        "dirac-power-expansion-action-terms",
        "canonical-action-obstruction",
        "wavefront-propagation",
        "categorical-q-ext-deriv-remark",
        "observation-physical-roles",
        "observation-fermion-action",
        "filtered-dynamical-slice-lawvere-jet-remark",
        "observer-relational-place-theophrastus-remark",
        "vector-calculus-bridge",
        "q-laplacian-interpretation",
        "q-harmonic-particle",
      ],
    }),
    section({
      title: "Compléments sur les transformations: Complements on Integral Transforms",
      label: "sec:qou-complements-transforms",
      blocks: [
        "qou-complements-transforms-intro",
        "brings-geometric-connection",
        "complex-substrate-interpretation",
        "categorical-instanton-remark",
        "instanton-on-shell",
        "self-dual-ses",
        "categorical-q-connection-remark",
        "q-torsion-existence",
        "quantum-torsion-motivation",
        "q-heat-equation-elaboration",
        "q-heat-equation-exists-proof",
        "q-heat-equation-unique-proof",
        "categorical-laplace-transform-remark",
        "categorical-laplace-transform-properties",
        "categorical-laplace-q-heat-resolvent",
        "categorical-fourier-transform-properties",
        "categorical-fourier-brings-dft",
        "categorical-fourier-transform-exists-harmonic",
        "categorical-fourier-transform-unique-invariance",
        "q-resolvent-properties",
        "spectral-duality-clark-limit-diagram",
        "q-exponential-realisations",
        "q-exp-finite-field-obstruction",
        "q-exp-p-adic",
        "q-exp-p-adic-table-data",
        "categorical-laplace-three-contexts",
        "q-logarithm-remark",
      ],
    }),
    section({
      title: "Compléments sur le dilogarithme: Complements on the q-Dilogarithm",
      label: "sec:qou-complements-dilogarithm",
      blocks: [
        "qou-complements-dilogarithm-intro",
        "q-logarithm-properties",
        "q-dilogarithm-properties",
        "q-dilog-three-contexts",
        "q-dilog-archimedean",
        "q-dilog-heat-partition",
        "q-dilog-physical-meaning",
        "tqft-context",
        "sqrt-q-ribbon-structure",
        "sign-as-spin-structure",
        "reeb-u1-five-roles",
        "levi-generalisation",
        "quantum-gauge-group-category",
        "simplicity-from-category",
        "frobenius-simplification",
        "j1e-local-states",
        "classical-recovery",
        "q-torsion-leaf-minimum",
        "q-harmonic-physical",
        "schrodinger-jet-coaction",
        "braiding-naturality-simplicity-and-euler-divided-powers",
        "braiding-naturality-simplicity-and-euler-divided-powers-proof",
        "braiding-naturality-simplicity-and-euler-divided-powers-comparison",
        "fundamental-object-simple-observable-quotient",
        "fundamental-object-simple-observable-quotient-proof",
      ],
    }),
  ],
});
