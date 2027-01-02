import { chapter, section } from "../../schema/builders";

/**
 * Quantum Networks and Entanglement.
 *
 * Opened 2026-11-30 (owner card, front F7 of epic qou-mfx2: "might be new
 * chapter... i feel like more content will land here"; title chosen by the
 * owner). First content: the finite electrical-network layer formalised in
 * `lean/MathlibExt/Electrical` — Kirchhoff networks and effective resistance,
 * Kron reduction (Schur complement), Kron-exact (Kennelly) refinement, and
 * towers of networks with their free and wired limits. Every statement is a
 * Lean theorem.
 */
export default chapter({
  title: "Quantum Networks and Entanglement",
  label: "chap:quantum-networks-entanglement",
  sections: [
    section({
      title: "Electrical networks and Kron reduction",
      label: "sec:electrical-networks-kron",
      blocks: [
        "quantum-networks-intro",
        "quantum-networks-and-entanglement-chapter-thread",
        "electrical-networks-kron-intro",
        "electrical-network",
        "electrical-network-passive-properties",
        "vacuum-network-principles",
        "vacuum-network-principles-proof",
        "reduced-mass-series-conductance-remark",
        "cellular-dirac-bridge",
        "cellular-dirac-bridge-proof",
        "kron-reduction",
        "kron-reduction-proof",
        "incoherent-transmission-composition",
        "incoherent-transmission-composition-proof",
        "incoherent-transmission-premise",
        "transport-material-boundary",
        "kennelly-stellar-exact",
        "kennelly-stellar-exact-proof",
        "kron-tower-resistance",
        "kron-tower-resistance-proof",
        "kenyon-angle-divided-powers",
        "kenyon-angle-divided-powers-proof",
        "vertex-operator-path-action",
        "vertex-operator-path-action-proof",
        "vertex-operator-kron-tower",
        "vertex-operator-kron-tower-proof",
        "vertex-operator-tower-graph",
        "vertex-operator-tower-graph-proof",
      ],
    }),
    section({
      title: "Finite duality over ordered rings",
      label: "sec:finite-duality-ordered-rings",
      blocks: [
        "ordered-ring-farkas",
        "ordered-ring-farkas-proof",
        "lp-weak-duality-ordered-ring",
        "lp-weak-duality-ordered-ring-proof",
        "lp-strong-duality",
        "lp-strong-duality-proof",
        "lp-duality-ordered-ring",
        "lp-duality-ordered-ring-proof",
        "sdp-weak-duality",
        "sdp-weak-duality-proof",
        "lagrangian-dual-function",
        "lagrangian-dual-function-proof",
        "lagrangian-dual-ray-cells",
        "lagrangian-dual-ray-cells-proof",
        "relaxed-vertex-rounding",
        "relaxed-vertex-rounding-proof",
        "canonical-exact-penalty-and-resistance-sandwich",
        "canonical-exact-penalty-and-resistance-sandwich-proof",
        "cascade-termination-light-cone",
        "cascade-termination-light-cone-proof",
      ],
    }),
    section({
      title: "The confinement ILP",
      label: "sec:confinement-ilp",
      blocks: [
        "confinement-ilp-intro",
        "confinement-ilp",
        "fixed-strand-q-ilp",
        "q-ilp-and-the-action",
        "confinement-ilp-cone",
        "confinement-ilp-cone-proof",
        "q-ilp-crystal-limit",
        "q-ilp-crystal-limit-proof",
        "confinement-ilp-transcription-remark",
      ],
    }),
    section({
      title: "Active pairs and the order of the states",
      label: "sec:active-pairs-order",
      blocks: [
        "active-pairs-intro",
        "pair-activation",
        "pair-activation-proof",
        "active-pair-crossings",
        "active-pair-crossings-proof",
        "active-pair-emission-test",
        "active-pair-emission-test-proof",
        "active-pair-order",
        "active-pair-order-proof",
        "active-pair-order-remark",
      ],
    }),
    section({
      title: "$\\mathrm{SU}_q(2)$ circuit laws, gyrator inductance, and Gröbner elimination",
      label: "sec:suq2-circuits-groebner",
      blocks: [
        "suq2-circuits-groebner-intro",
        "kron-groebner-elimination",
        "kron-groebner-elimination-proof",
        "rank-two-fibre-jimbo-braiding",
        "suq2-kirchhoff-gyrator-right-hand-rule",
        "suq2-kirchhoff-gyrator-right-hand-rule-proof",
      ],
    }),
    section({
      title: "Network collisions, rebound forces, and current rerouting",
      label: "sec:network-collisions-rebound-rerouting",
      blocks: [
        "network-collisions-rebound-rerouting-intro",
        "electrical-collision-rewrite-bridge",
        "electrical-collision-rewrite-bridge-proof",
        "collision-network-class-figure",
        "ohm-local-yang-baxter",
        "ohm-local-yang-baxter-proof",
        "electrical-braid-relation",
        "electrical-braid-relation-proof",
        "spectral-loop-current-scale-bridge",
        "spectral-loop-current-scale-bridge-proof",
      ],
    }),
    section({
      title: "Continuum Maxwell limit and constructive base-ring strata",
      label: "sec:maxwell-emergence-cartan-hodge",
      renamedFrom: ["sec:constructive-strata-electrical-networks"],
      blocks: [
        "maxwell-emergence-cartan-hodge-intro",
      ],
    }),
    section({
      title: "Notes et remarques: Kron reductions and Huygens $q$-geodesics",
      label: "sec:quantum-networks-complements",
      blocks: [
        "quantum-networks-complements-intro",
        "electrical-network-bridge",
      ],
    }),

    // ── Ring-first Hecke Plancherel, Springer, and closed-braid Alexander foundations (Vol 2 -> Vol 0 Tranche V2-1) ──
    section({
      title: "Hecke Plancherel, Springer, and closed-braid Alexander foundations",
      label: "sec:hecke-springer-alexander-foundations",
      blocks: [
        "hecke-springer-alexander-foundations-intro",
        "three-strand-vertex-character-markov",
        "three-strand-vertex-character-markov-proof",
        "split-hecke-plancherel-weights",
        "split-hecke-plancherel-weights-proof",
        "macdonald-hook-content-telescope",
        "macdonald-hook-content-telescope-proof",
        "nilpotent-fixed-flag-point-count",
        "nilpotent-fixed-flag-point-count-proof",
        "gln-springer-point-count-correspondence",
        "gln-springer-point-count-correspondence-proof",
        "closed-labelled-braid-alexander",
        "closed-labelled-braid-alexander-proof",
        "one-variable-alexander-torus",
        "one-variable-alexander-torus-proof",
        "two-strand-torus-conway-genus",
        "two-strand-torus-conway-genus-proof",
      ],
    }),
  ],
});
