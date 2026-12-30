import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fcc-up-tetrahedra-count",
  title: "Tetrahedra of one orientation in a finite set of sites",
  lean: { ref: "qou:QOU.Nuclear.FccUpTetrahedraCounting.fcc_up_tetrahedra_every_item" },
  proofs: ["prf:fcc-up-tetrahedra-count"],
  uses: ["prop:tetrahedral-simplicial-network-saturation"],
  tags: ["fcc-lattice", "tetrahedra", "counting"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Nuclear.FccUpTetrahedraCounting.fcc_up_tetrahedra_every_item. Axioms propext, Classical.choice, Quot.sound at most. That the t(v) and their mirror images are all the tetrahedra of nearest neighbours, and the bound 2A, is `QOU.Nuclear.FccUpTetrahedraCounting.cells_every_item` (`QOU/Nuclear/FccNearestNeighbourCells.lean`). Issue #21299." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, FCC cluster). Lean, sorry-free: `FccUpTetrahedraCounting.eq_of_two_common_vertices` and `mem_verts_iff_base`, `card_bases` (a), `card_upTets_le` and `card_upFaces` (b). The remark on the mirror images is by symmetry and is not in Lean." },
  ],
});
