import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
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
  uses: ["def:derived-atom"],
});
