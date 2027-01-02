import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:letters-of-degree-three",
  title: "Three letters from degree three under N0 and N2",
  proofs: ["prf:letters-of-degree-three"],
  lean: {
    ref: "qou:MathlibExt.Noether.NoetherAxioms.letters_of_degree_three",
    validation: "leanok",
  },
  uses: [
    "def:fundamental-object",
    "def:snake-identity",
    "prop:fundamental-strand-degree",
  ],
  tags: ["fundamental-strand", "volume-form", "noetherian"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Proved over arbitrary `[CommRing R] [Nontrivial R]` without braiding, balance, N1, W2 or W3 in `MathlibExt/NoetherAxioms.lean` (`MathlibExt.Noether.NoetherAxioms.letters_of_degree_three`, specialized from `NoetherAxioms.degree_and_size`, alongside `NoetherAxioms.letters_of_degree_two`, `dualBasis_of_exactPairing`, `NoetherAxioms.exterior_ranks_of_degree_two`, and `NoetherAxioms.exterior_ranks_of_degree_three`). Bean qou-sm3f.",
    },
  ],
});
