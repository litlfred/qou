import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Statement wording (owner card 2026-12-07, 'Draft all fixes as PRs'): 'S_3 symmetry ensures independence from position' holds for closures up to isotopy, not for normal forms; reworded accordingly." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration CategoricalProton.unique_up_to_isotopy proves that two proton records with equal skein data, mass and chirality are equal; uniqueness of the Hecke normal form of $\\mathcal{B}_3(\\mathfrak{u}, \\mathfrak{u}, \\mathfrak{d})$ and the $S_3$ independence are not formalised." },
  ],
  label: "prop:categorical-proton-unique",
  title: "Uniqueness of the categorical proton up to braid isotopy",
  lean: { ref: "qou:QOU.CategoricalProton.unique_up_to_isotopy",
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
