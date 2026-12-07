import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-neutron-unique",
  title: "Uniqueness of the categorical neutron up to braid isotopy",
  lean: { ref: "qou:QOU.CategoricalNeutron.unique_up_to_isotopy",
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
    { kind: "status", date: "2026-12-07", body: "Statement wording (owner card 2026-12-07, 'Draft all fixes as PRs'): 'S_3 symmetry ensures independence from position' holds for closures up to isotopy, not for normal forms; reworded accordingly." },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration CategoricalNeutron.unique_up_to_isotopy derives equality of two neutron structures from an assumed equality of their four fields; uniqueness of the Hecke normal form of $\\mathcal{B}_3(\\mathfrak{u}, \\mathfrak{d}, \\mathfrak{d})$ in $H_3(q)$ and the $S_3$-independence are not formalised.",
    },
  ],
});
