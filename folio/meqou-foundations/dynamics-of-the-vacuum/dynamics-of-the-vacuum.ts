import { chapter, section } from "../../schema/builders";

/**
 * Chapter: Dynamics of the Vacuum.
 *
 * Owner card taps 2026-12-18 (title "Dynamics of the vacuum"; ambient
 * hypothesis "jet-rigid"; "go. implement"). The dynamics of a quantum
 * universe (C, A) stated before any transcription functor tau and before
 * any observability axiom: the aether ring and its chirality, jet orders,
 * the Hecke relation from the braiding, the Dirac operator and the
 * Lagrangian. Plan: Vol I work plan "Dynamics of the vacuum".
 *
 * Labels are unchanged by the move, so cross-references keep working.
 * Uniqueness statements stay in the QOU chapter, where observability
 * supplies the missing hypothesis.
 */
export default chapter({
  title: "Dynamics of the Vacuum",
  label: "chap:dynamics-of-the-vacuum",
  sections: [
    section({
      title: "The aether ring and chirality",
      label: "sec:vacuum-aether-ring",
      blocks: [
        "dynamics-of-the-vacuum-intro",
        "vacuum-aether-ring-intro",
        "substrate-parameter",
        "vacuum-ring-strand",
        "vacuum-ring-strand-proof",
        "vacuum-ring-quantum-sl",
        "vacuum-ring-quantum-sl-proof",
        "aether-parameter-formal-group",
        "q-generic-ground-ring",
        "hyperbolic-coordinate-o",
        "hyperbolic-coordinate-o-reading",
        "quantum-planck-constant",
        "q-step",
        "q-step-convention",
        "jackson-q-calculus-geometric-grid",
        "jackson-q-calculus-geometric-grid-proof",
        "quantum-integer-growth-bounds",
        "quantum-integer-growth-bounds-proof",
      ],
    }),

    section({
      title: "Jet orders",
      label: "sec:vacuum-jet-orders",
      blocks: [
        "vacuum-jet-orders-intro",
        "loop-parameter-lift",
        "loop-parameter-lift-proof",
      ],
    }),

    section({
      title: "Braid relations and the Hecke relation",
      label: "sec:vacuum-braid-relations",
      blocks: [
        "vacuum-braid-relations-intro",
        "hecke-relations-from-braiding",
        "braiding-eigenvalue-extraction",
        "braiding-eigenvalue-extraction-proof",
        "tl-relations-from-self-dual-strand",
      ],
    }),

    // Owner Carl 2026-12-29: one definition of force for every strand, before
    // transcription and names no force.
    section({
      title: "Forces, sectors and exterior states",
      label: "sec:vacuum-forces",
      blocks: [
        "vacuum-forces-intro",
        "strand-force",
        "phase-or-force",
        "phase-or-force-proof",
        "strand-degree",
        "strand-degree-properties",
        "strand-degree-properties-proof",
        "elementary-strand",
        "elementary-strand-force",
        "elementary-strand-force-proof",
        "elementary-strand-scope",
        "strand-sector",
        "sector-independence",
        "sector-independence-proof",
        "independent-strands",
        "strands-split",
        "strands-split-proof",
        "independent-strands-meet",
        "independent-strands-meet-proof",
        "simple-strands-split",
        "simple-strands-split-proof",
        "strands-split-scope",
        "braid-depth",
        "braid-depth-scope",
        "bodies-by-turns",
        "held-by-a-force",
        "average-over-strands",
        "exterior-states",
        "raising-maps",
        "raising-maps-proof",
        "hecke-strand",
        "coherent-strands",
        "coherent-strands-pullback",
        "coherent-strands-pullback-proof",
        "coherent-roots-and-turns",
        "two-eigenvalue-strand",
        "two-eigenvalue-strand-proof",
        "strand-dimension-duality",
        "strand-dimension-duality-proof",
        "multiplicative-families-of-shapes",
        "multiplicative-families-of-shapes-proof",
        "strand-pair-endomorphisms",
        "strand-pair-endomorphisms-proof",
        "exterior-states-of-a-sum",
        "exterior-states-of-a-sum-splitting",
        "exterior-states-of-a-sum-splitting-proof",
        "volume-form-of-a-sum",
        "volume-form-of-a-sum-proof",
        "strand-forces-scope",
      ],
    }),

    section({
      title: "Transfer elements",
      label: "sec:vacuum-transfer",
      blocks: [
        "vacuum-transfer-intro",
        "transfer-matrix-difference-equation",
        "transfer-element-identities",
        "hecke-transfer-matrix-operator",
        "hecke-transfer-matrix-identities",
        "hecke-transfer-matrix-identities-proof",
        "hecke-chebyshev-crossing-coefficients",
      ],
    }),

    section({
      title: "Covariance on the quantum plane",
      label: "sec:vacuum-quantum-plane",
      blocks: [
        "vacuum-quantum-plane-intro",
        "quantum-su2",
        "quantum-plane-covariant-action",
        "quantum-plane-module-algebra",
        "quantum-plane-module-algebra-proof",
        "covariant-q-laplacian",
        "covariant-q-laplacian-central",
        "covariant-q-laplacian-central-proof",
        "q-laplacian-diagonal-by-degree",
        "q-laplacian-diagonal-by-degree-proof",
        "transfer-commutes-q-laplacian",
        "transfer-commutes-q-laplacian-proof",
        "wess-zumino-derivatives",
        "wz-eps-laplacian-vanishes",
        "wz-eps-laplacian-vanishes-proof",
        "q-casimir-from-dilatation",
        "q-casimir-from-dilatation-proof",
        "quantum-plane-invariant-form",
        "quantum-plane-invariant-form-proof",
        "wz-laplacian-is-casimir",
        "q-laplacian-heat-dimension",
      ],
    }),

    section({
      title: "Calculus on the aether",
      label: "sec:vacuum-calculus",
      blocks: [
        "vacuum-calculus-intro",
        "universal-calculus-karoubi",
        "categorical-q-ext-deriv",
        "categorical-q-ext-deriv-exists",
        "categorical-q-ext-deriv-exists-proof",
        "categorical-q-ext-deriv-unique",
        "categorical-q-ext-deriv-unique-proof",
        "categorical-dq-squared",
        "categorical-dq-squared-proof",
        "categorical-q-connection",
        "categorical-q-connection-exists",
        "categorical-q-connection-exists-proof",
        "categorical-q-connection-unique",
        "categorical-q-connection-unique-proof",
      ],
    }),

    section({
      title: "The $q$-exponential and the $q$-logarithm",
      label: "sec:vacuum-q-exp-log",
      blocks: [
        "vacuum-q-exp-log-intro",
        "q-exponential",
        "q-exponential-exists",
        "q-exponential-exists-proof",
        "q-exponential-unique",
        "q-exponential-unique-proof",
        "q-logarithm",
        "q-logarithm-exists",
        "q-logarithm-exists-proof",
        "q-logarithm-unique",
        "q-logarithm-unique-proof",
      ],
    }),

    section({
      title: "The Dirac operator",
      label: "sec:vacuum-dirac",
      blocks: [
        "categorical-dirac-operator-intro",
        "odd-dirac-operator",
        "odd-dirac-square-laplacian",
        "odd-dirac-square-laplacian-proof",
        "dirac-propagator",
        "dirac-propagator-proof",
        "braiding-dirac-twist-defect",
        "braiding-dirac-twist-defect-proof",
        "categorical-dirac-operator",
        "module-connection-twist",
        "module-connection-twist-proof",
        "categorical-dirac-operator-exists",
        "categorical-dirac-operator-exists-proof",
        "dirac-square-varying-parameter",
        "dirac-square-varying-parameter-proof",
        "dq-square-varying-parameter",
        "dq-square-varying-parameter-proof",
        "q-dirac-weitzenbock",
        "q-dirac-weitzenbock-proof",
        "coaction-defect-composition",
        "coaction-defect-composition-proof",
        "connection-jet-of-coaction",
        "connection-jet-of-coaction-proof",
        "varying-parameter-reading",
        "varying-parameter-reading-proof",
        "dirac-operator-origin-remark",
      ],
    }),

    section({
      title: "The Koszul pair of a strand",
      label: "sec:vacuum-koszul",
      blocks: [
        "koszul-pair-intro",
        "koszul-pair",
        "koszul-dirac",
        "koszul-dirac-proof",
        "koszul-pair-two-strands",
      ],
    }),

    section({
      title: "The Lagrangian",
      label: "sec:vacuum-lagrangian",
      blocks: [
        "categorical-lagrangian-intro",
        "categorical-lagrangian",
        "categorical-lagrangian-exists",
        "categorical-lagrangian-exists-proof",
        "lagrangian-degree-split",
      ],
    }),

    section({
      title: "The action on the jet tower",
      label: "sec:vacuum-action",
      blocks: [
        "vacuum-action-intro",
        "truncated-action",
        "categorical-action-jet-sequence",
      ],
    }),

    // ── Ground-ring step identities, weight-two polylogarithms, and conic-duality certificates (qou-axp1 Tranche A14) ──
    section({
      title: "Ground-ring step identities, polylogarithm reductions, and conic-duality certificates",
      label: "sec:ground-ring-polylog-conic-certificates",
      blocks: [
        "ground-ring-polylog-conic-intro",
        "ground-ring-q-step-identities",
        "ground-ring-q-step-identities-proof",
        "ground-ring-char-p-normalisations",
        "pre-bloch-pentagon-quotient",
        "pre-bloch-pentagon-quotient-proof",
        "clausen-unit-circle-pentagon",
        "clausen-unit-circle-pentagon-proof",
        "weight-two-li11-depth-reduction",
        "weight-two-li11-depth-reduction-proof",
        "ordered-field-strict-dual-slack-uniqueness",
        "ordered-field-strict-dual-slack-uniqueness-proof",
        "commutative-ring-reduced-cost-decomposition",
        "commutative-ring-reduced-cost-decomposition-proof",
        "mixture-sdp-weak-duality",
        "mixture-sdp-weak-duality-proof",
      ],
    }),
  ],
});
