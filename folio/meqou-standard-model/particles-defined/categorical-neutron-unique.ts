import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-neutron-unique",
  title: "Uniqueness of the Hecke normal form of the categorical neutron",
  lean: { ref: "qou:QOU.CategoricalNeutron.unique_normal_form",
    validation: "not_checked",
  },
  uses: [
    "def:categorical-neutron",
    "prop:categorical-neutron-exists",
    "prop:hadron-unique",
  ],
  proofs: ["prf:categorical-neutron-unique"],
  tags: ["uniqueness", "neutron"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Narrowed to what `unique_normal_form` proves (result-completeness standing rule 4): uniqueness of the normal form of the fixed Borromean word, and conjugate generators with distinct normal forms. Uniqueness up to braid isotopy of the closure (the S3 symmetry of the Borromean rings) is in `rem:borromean-closure-position-symmetry` (rule 3)." },
    { kind: "note", date: "2026-12-07", body: "Lean now backs the normal-form claims: `QOU.CategoricalNeutron.unique_normal_form` proves that the Borromean word has exactly one normal form in $H_3(q)$ (via a faithful $6 \\times 6$ left regular representation), and that conjugate generators $\\sigma_1, \\sigma_2$ have distinct normal forms. The isotopy of the three labelled Borromean closures is not formalised; it is the standard symmetry of the Borromean rings. The 2026-11-29 caveat refers to the previous target `unique_up_to_isotopy`, which is kept." },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration CategoricalNeutron.unique_up_to_isotopy derives equality of two neutron structures from an assumed equality of their four fields; uniqueness of the Hecke normal form of $\\mathcal{B}_3(\\mathfrak{u}, \\mathfrak{d}, \\mathfrak{d})$ in $H_3(q)$ and the $S_3$-independence are not formalised.",
    },
  ],
});
