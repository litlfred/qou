import { chapter, section } from "../../schema/builders";

/**
 * Annex B: Computational and Dual-Certificate Algorithms.
 *
 * The compact nine-block L_0..L_4 computational and rationalized dual-certificate
 * algorithms (qou-mba8). Finite duality, transfer matrices and the 4_1 / 5_2 Stokes
 * data moved to Annexes I, J and H (owner card 2026-12-27 "Split into four appendices").
 */
export default chapter({
  tabLabel: "B",
  title: "Computational and Dual-Certificate Algorithms",
  label: "app:mass-binding-algorithms",
  sections: [
    section({
      title: "$\\mathcal{L}_0\\text{--}\\mathcal{L}_4$ computational and dual-certificate algorithms",
      label: "sec:mba-canonical-chain",
      blocks: [
        "mba-intro",
        "appendix-mass-binding-algorithms-chapter-thread",
        "hecke-gs-monotone-transfer",
        "hecke-permutahedron-sweep",
        "ecat-radical-shadow-price",
        "confinement-tower-chamber-gs",
        "substrate-period-mass-resolvent",
        "tetrahedral-simplicial-nuclear-binding",
        "q-beta-chirality-jet-evaluation",
        "rationalized-dual-slack-certificate",
        "collision-height-sdp-certificate",
        "lp-sdp-bootstrap-prior-art",
        "permutohedral-anstar-covering-kissing-and-voronoi-comparison",
        "euler-heisenberg-vacuum-birefringence-and-schwinger-comparison",
      ],
    }),
  ],
});
