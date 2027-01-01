import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kennelly-stellar-exact",
  lean: { ref: "qou:QOU.QuantumNetworks.kennelly_stellar_exact_full" },
  title: "Kron-exact refinements: the Kennelly identity, stellar and series subdivision, and an edge split that is not exact",
  uses: ["def:electrical-network", "prop:kron-reduction"],
  cites: ["kennelly1899", "curtis-ingerman-morrow1998"],
  proofs: ["prf:kennelly-stellar-exact"],
  tags: ["electrical-network", "kron-reduction", "star-mesh", "kennelly", "refinement"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Front F7 (epic qou-mfx2). Lean, sorry-free: `MathlibExt/Electrical/StellarRefinement.lean` (`kennelly`, `stellar_exact`), `StellarMany.lean` (`kennelly_share`, `stellar_refine_exact`), `StellarAll.lean` (`stellar_connected`, `stellarAll_exact`, `stellarAll_effRes`), `SeriesSubdivision.lean` (`subdiv_connected`, `subdiv_exact`, `subdiv_effRes`), `QOU/BraidsAndKnots/StellarTetrahedron.lean` (`star_mesh_equal`, `stellar_tet_exact`, `refined_positive`), `QOU/BringsSurface/BlockConeIdempotents.lean` (`edge_split_not_exact`, over ℝ), `QOU/BringsSurface/GluedSphereKnotsTransfer.lean` (`clique_one_new`, `fine_cells_le`). The sibling `kennelly-stellar-exact.lean` states items 1–6 as one theorem, `QOU.QuantumNetworks.kennelly_stellar_exact_full`, discharged by these lemmas. Not proved: a general no-go saying that no refinement is both Kron-exact and shape-regular; refinements that remove degree-3 edges are not ruled out.",
    },
  ],
});
