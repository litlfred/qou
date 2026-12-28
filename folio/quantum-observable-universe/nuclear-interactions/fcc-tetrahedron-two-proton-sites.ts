import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fcc-tetrahedron-two-proton-sites",
  title: "With two of the four parity classes of the FCC lattice as proton sites, every nearest-neighbour tetrahedron holds two protons and two neutrons",
  lean: { ref: "qou:QOU.Nuclear.AlphaStepLabelling.fcc_tetrahedron_every_item" },
  proofs: ["prf:fcc-tetrahedron-two-proton-sites"],
  uses: ["prop:tetrahedral-simplicial-network-saturation"],
  tags: ["fcc-lattice", "alpha-cluster", "quartet"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.AlphaStepLabelling.fcc_tetrahedron_every_item (QOU/Nuclear/FccTetrahedronEveryItem.lean); before, it named tetrahedron_two_protons only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21324." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, alpha cluster). Lean, sorry-free: `AlphaStepLabelling.cls_ne_of_NN` (a), `tetrahedron_two_protons` with `two_p_of_four_distinct` (b), `face_of_quartet_mixed` (faces). The proton classes in Lean are the two named in the statement; the remark on any two classes follows from the proof of (b)." },
  ],
});
