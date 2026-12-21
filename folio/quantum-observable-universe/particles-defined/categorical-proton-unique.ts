import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"Why the labelled closed links for the different placements are isotopic is discussed in [the Borromean position-symmetry remark](#rem:borromean-closure-position-symmetry).\" That remark already links back to prop:categorical-proton-unique." },
    { kind: "status", date: "2026-12-11", body: "Narrowed to what `unique_normal_form` proves (result-completeness standing rule 4): uniqueness of the normal form of the fixed Borromean word, and conjugate generators with distinct normal forms. Uniqueness up to braid isotopy of the closure (the S3 symmetry of the Borromean rings) is in `rem:borromean-closure-position-symmetry` (rule 3)." },
    { kind: "note", date: "2026-12-07", body: "Lean now backs the normal-form claims: `QOU.CategoricalProton.unique_normal_form` proves that the Borromean word has exactly one normal form in $H_3(q)$ (via a faithful $6 \\times 6$ left regular representation), and that conjugate generators $\\sigma_1, \\sigma_2$ have distinct normal forms. The isotopy of the three labelled Borromean closures is not formalised; it is the standard symmetry of the Borromean rings. The 2026-11-29 caveat refers to the previous target `unique_up_to_isotopy`, which is kept." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration CategoricalProton.unique_up_to_isotopy proves that two proton records with equal skein data, mass and chirality are equal; uniqueness of the Hecke normal form of $\\mathcal{B}_3(\\mathfrak{u}, \\mathfrak{u}, \\mathfrak{d})$ and the $S_3$ independence are not formalised." },
  ],
  label: "prop:categorical-proton-unique",
  title: "Uniqueness of the Hecke normal form of the categorical proton",
  lean: { ref: "qou:QOU.CategoricalProton.unique_normal_form",
    validation: "not_checked",
  },
  uses: [
    "def:categorical-proton",
    "prop:categorical-proton-exists",
    "prop:hadron-unique",
  ],
  proofs: ["prf:categorical-proton-unique"],
  tags: ["uniqueness", "proton"],
});
