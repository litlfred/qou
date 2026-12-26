import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-strand-braid-length-filtration",
  title: "In the census of short three-strand pure words, the strands become linked as a whole only at length six, where the Borromean cubes carry Gauss triple count plus or minus one",
  lean: { ref: "qou:QOU.StandardModel.BraidLengthFiltrationComponentsAndBrunnianBirth.borromean_cubes_connect_at_degree_two" },
  uses: ["prop:lepton-and-quark-word-components", "prop:pure-braids-and-independent-labels"],
  tags: ["pure-braid", "milnor-invariant", "census"],
  proofs: ["prf:three-strand-braid-length-filtration"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers BraidLengthFiltrationComponentsAndBrunnianBirth. Decided on the census of 1,457 freely reduced words of length at most 6 from BorromeanPureBraidUniquenessAndNeutronOrientationN26. Sorry-free, no measured value." },
  ],
});
