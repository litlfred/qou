import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "The 2026-11-29 caveat is superseded: lean.ref is the theorem inductive_gb_reduction_bound, which proves the bound min(6*12^(k-1), n!) from the no-splitting hypothesis. The statement now states that hypothesis (standing rule 2); why separated supports imply it is rem:inductive-gb-reduction-separation, not formalised." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration inductiveGBReduction is a definition of the bounds as a proposition about context data and proves nothing; the bound $\\min(6 \\cdot 12^{k-1}, n!)$ on the number of normal-form terms is not formalised." },
  ],
  label: "prop:inductive-gb-reduction",
  title: "Inductive Gröbner--Shirshov reduction",
  tags: [
    "groebner-shirshov",
    "inductive",
    "normal-form",
    "hecke-algebra",
  ],
  lean: { ref: "qou:QOU.Interactions.inductive_gb_reduction_bound",
    validation: "not_checked",
  },
  uses: ["def:derived-atom", "prop:separated-support-count"],
});
