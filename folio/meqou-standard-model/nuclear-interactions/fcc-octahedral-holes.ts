import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fcc-octahedral-holes",
  title: "The octahedral holes of the face-centred cubic lattice",
  lean: { ref: "qou:QOU.Nuclear.FccOctahedralCavities.fcc_octahedral_holes_every_item" },
  proofs: ["prf:fcc-octahedral-holes"],
  uses: ["prop:fcc-up-tetrahedra-count"],
  tags: ["fcc-lattice", "octahedra", "euler-characteristic"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.FccOctahedralCavities.fcc_octahedral_holes_every_item (QOU/Nuclear/FccOctahedraEveryItem.lean); before, it named euler_density_with_octahedra only. The counts are now proved at every point of the lattice. Axioms propext, Classical.choice, Quot.sound at most. Issue #21324." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, FCC cluster). Lean, sorry-free: `FccOctahedralCavities.octVerts_mem_fcc` and `octVerts_adj_or_opp` (a), `card_nbrs`, `card_starTriangles`, `card_starTets`, `card_octCentres`, `euler_density_clique` and `euler_density_with_octahedra` (b). The counts 12, 24 and 8 are at the origin by a finite check, with the twelve neighbours given as a list; that the list is complete, and the translation to other points, are in the written proof only. The reading as an Euler characteristic per site is commentary." },
  ],
});
