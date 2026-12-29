import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fcc-tetrahedron-two-proton-sites",
  title: "With two of the four parity classes of the FCC lattice as proton sites, every nearest-neighbour tetrahedron holds two protons and two neutrons",
  lean: { ref: "qou:QOU.Nuclear.AlphaStepLabelling.tetrahedron_two_protons" },
  proofs: ["prf:fcc-tetrahedron-two-proton-sites"],
  uses: ["prop:tetrahedral-simplicial-network-saturation"],
  tags: ["fcc-lattice", "alpha-cluster", "quartet"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, alpha cluster). Lean, sorry-free: `AlphaStepLabelling.cls_ne_of_NN` (a), `tetrahedron_two_protons` with `two_p_of_four_distinct` (b), `face_of_quartet_mixed` (faces). The proton classes in Lean are the two named in the statement; the remark on any two classes follows from the proof of (b)." },
  ],
});
