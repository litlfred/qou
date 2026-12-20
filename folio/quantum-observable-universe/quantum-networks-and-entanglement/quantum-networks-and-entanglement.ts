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
        "facet-stellar-area-split",
        "facet-stellar-area-split-proof",
        "facet-split-net-depth2-figure",
        "facet-split-net-sim",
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
      title: "The confinement ILP",
      label: "sec:confinement-ilp",
      blocks: [
        "confinement-ilp-intro",
        "confinement-ilp",
        "confinement-ilp-cone",
        "confinement-ilp-cone-proof",
        "q-ilp-crystal-limit",
        "q-ilp-crystal-limit-proof",
        "confinement-ilp-transcription-remark",
      ],
    }),
    section({
      title: "$\\mathrm{SU}_q(2)$ circuit laws, gyrator inductance, and Gröbner elimination",
      label: "sec:suq2-circuits-groebner",
      blocks: [
        "suq2-circuits-groebner-intro",
        "kron-groebner-elimination",
        "kron-groebner-elimination-proof",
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
        "ohm-local-yang-baxter",
        "ohm-local-yang-baxter-proof",
        "electrical-braid-relation",
        "electrical-braid-relation-proof",
        "spectral-loop-current-scale-bridge",
        "spectral-loop-current-scale-bridge-proof",
        "high-energy-impact-folding-rebound",
        "high-energy-impact-folding-rebound-proof",
        "tetrahedral-simplicial-network-saturation",
        "tetrahedral-simplicial-network-saturation-proof",
        "q-cell-fcc-deficit-closed-form",
        "q-cell-fcc-deficit-closed-form-proof",
        "tetrahedron-plaquette-hinge-spectral-bridge",
        "tetrahedron-plaquette-hinge-spectral-bridge-proof",
      ],
    }),
    section({
      title: "Electroweak Cartan projection, continuum Maxwell limit, and constructive base-ring strata",
      label: "sec:maxwell-emergence-cartan-hodge",
      renamedFrom: ["sec:constructive-strata-electrical-networks"],
      blocks: [
        "maxwell-emergence-cartan-hodge-intro",
        "qem-cartan-line-projection",
        "qem-cartan-line-projection-proof",
        "reeb-hodge-continuum-maxwell-limit",
        "reeb-hodge-continuum-maxwell-limit-proof",
        "electrical-network-constructive-strata",
        "electrical-network-constructive-strata-proof",
      ],
    }),
    section({
      title: "Huygens $q$-geodesics and tetrahedral belt folding",
      label: "sec:huygens-q-geodesic-belt-folding",
      blocks: [
        "huygens-q-geodesic-belt-folding-intro",
        "huygens-q-geodesic-caustic-and-belt-folding",
        "huygens-q-geodesic-caustic-and-belt-folding-proof",
        "spacetime-aw3-unimodular-td-pachner",
        "spacetime-aw3-unimodular-td-pachner-proof",
      ],
    }),
    section({
      title: "Notes et remarques: Kron reductions and Huygens $q$-geodesics",
      label: "sec:quantum-networks-complements",
      blocks: [
        "quantum-networks-complements-intro",
        "facet-stellar-area-split-reading",
        "electrical-network-bridge",
        "huygens-q-geodesic-caustic-and-belt-folding-remark",
        "pachner-2-3-regge-cocycle-and-aw3-remark",
      ],
    }),
  ],
});
