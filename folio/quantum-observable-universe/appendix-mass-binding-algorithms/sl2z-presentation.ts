import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sl2z-presentation",
  title: "The presentation $\\mathrm{SL}(2, \\mathbb{Z}) = \\langle S, T \\mid S^4 = 1,\\ TSTST = S \\rangle$",
  lean: { ref: "qou:SL2ZPresentation.existsUnique_hom",
    validation: "not_checked",
  },
  cites: ["serre1980-trees", "garoufalidis-wheeler-modular"],
  proofs: ["prf:sl2z-presentation"],
  tags: ["modular-group", "group-presentation", "sl2z"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/SL2ZPresentation.lean, no sorry and no axiom. existsUnique_hom is the statement, with S and T Mathlib's ModularGroup.S and ModularGroup.T. Steps: exists_word (normal form s^i m s^j), word_entries (entries of products of T and TST), injective_of_relations; generation is Mathlib's SpecialLinearGroup.SL2Z_generators. Candidate user: prop:garoufalidis-wheeler-modularity-on-generators part 2, whose Lean route does not import this module." },
  ],
});
