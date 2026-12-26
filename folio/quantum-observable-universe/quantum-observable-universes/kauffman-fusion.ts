import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:kauffman-fusion",
  title: "On two strands a chiral crossing leaves only the identity and the cup-cap",
  proofs: ["prf:kauffman-fusion"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.kauffman_fusion",
    validation: "not_checked",
  },
  uses: ["thm:kauffman-crossing", "thm:fusion-from-simple-fundamental-object", "def:snake-identity"],
  tags: ["fusion", "braiding", "temperley-lieb", "loop-value"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Proved over any commutative ring. Lean: MathlibExt/QuantumSL2/KauffmanSquare.lean (exists_basis_kauffman: the eigenbasis; exists_eq_kauffman_of_slidesFor: the localisation; existsUnique_fibreEnd_eq: the functor).",
    },
  ],
});
