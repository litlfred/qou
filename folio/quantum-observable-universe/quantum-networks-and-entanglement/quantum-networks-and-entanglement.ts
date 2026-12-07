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
      title: "Introduction",
      label: "sec:quantum-networks-intro",
      blocks: [
        "quantum-networks-intro",
      ],
    }),
    section({
      title: "Electrical networks and Kron reduction",
      label: "sec:electrical-networks-kron",
      blocks: [
        "electrical-network",
        "kron-reduction",
        "kron-reduction-proof",
        "kennelly-stellar-exact",
        "kennelly-stellar-exact-proof",
        "facet-stellar-area-split",
        "facet-stellar-area-split-proof",
        "facet-stellar-area-split-reading",
        "facet-split-net-depth2-figure",
        "facet-split-net-sim",
        "kron-tower-resistance",
        "kron-tower-resistance-proof",
        "electrical-network-bridge",
        "kenyon-angle-divided-powers",
        "kenyon-angle-divided-powers-proof",
      ],
    }),
    section({
      title: "$\\mathrm{SU}_q(2)$ circuit laws, gyrator inductance, and Gröbner elimination",
      label: "sec:suq2-circuits-groebner",
      blocks: [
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
        "electrical-collision-rewrite-bridge",
        "electrical-collision-rewrite-bridge-proof",
        "spectral-loop-current-scale-bridge",
        "spectral-loop-current-scale-bridge-proof",
        "high-energy-impact-folding-rebound",
        "high-energy-impact-folding-rebound-proof",
        "tetrahedral-simplicial-network-saturation",
        "tetrahedral-simplicial-network-saturation-proof",
        "q-cell-fcc-deficit-closed-form",
        "q-cell-fcc-deficit-closed-form-proof",
        "tetrahedral-electrical-stokes-binding-benchmark",
        "tetrahedron-plaquette-hinge-spectral-bridge",
        "tetrahedron-plaquette-hinge-spectral-bridge-proof",
        "tetrahedron-loop-routing-numerical-comparison",
      ],
    }),
    section({
      title: "Electroweak Cartan projection and the continuum Maxwell limit",
      label: "sec:maxwell-emergence-cartan-hodge",
      blocks: [
        "qem-cartan-line-projection",
        "qem-cartan-line-projection-proof",
        "reeb-hodge-continuum-maxwell-limit",
        "reeb-hodge-continuum-maxwell-limit-proof",
      ],
    }),
    section({
      title: "Constructive base-ring strata of the network calculus",
      label: "sec:constructive-strata-electrical-networks",
      blocks: [
        "electrical-network-constructive-strata",
        "electrical-network-constructive-strata-proof",
      ],
    }),
    section({
      title: "Huygens $q$-geodesics and tetrahedral belt folding",
      label: "sec:huygens-q-geodesic-belt-folding",
      blocks: [
        "huygens-q-geodesic-caustic-and-belt-folding",
        "huygens-q-geodesic-caustic-and-belt-folding-proof",
        "huygens-q-geodesic-caustic-and-belt-folding-remark",
      ],
    }),
  ],
});
