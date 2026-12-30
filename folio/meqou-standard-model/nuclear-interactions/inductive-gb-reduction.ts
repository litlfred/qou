import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Interactions.inductive_gb_reduction_every_item (QOU/Confinement/InductiveReductionEveryItem.lean); before, it named inductive_gb_reduction_bound only. The hypothesis that products of basis words do not split is no longer assumed: it is proved from the separation of the supports, for blocks of any size. Axioms propext, Classical.choice, Quot.sound at most. Issue #21345." },
    { kind: "status", date: "2026-12-11", body: "(Superseded 2026-12-28.) The 2026-11-29 caveat is superseded: lean.ref is the theorem inductive_gb_reduction_bound, which proves the bound min(6*12^(k-1), n!) from the no-splitting hypothesis. The statement now states that hypothesis (standing rule 2); why separated supports imply it is rem:inductive-gb-reduction-separation, not formalised." },
    { kind: "caveat", date: "2026-11-29", body: "(Superseded 2026-12-28.) The Lean declaration inductiveGBReduction is a definition of the bounds as a proposition about context data and proves nothing; the bound $\\min(6 \\cdot 12^{k-1}, n!)$ on the number of normal-form terms is not formalised." },
  ],
  label: "prop:inductive-gb-reduction",
  title: "Inductive Gröbner--Shirshov reduction",
  tags: [
    "groebner-shirshov",
    "inductive",
    "normal-form",
    "hecke-algebra",
  ],
  lean: { ref: "qou:QOU.Interactions.inductive_gb_reduction_every_item",
    validation: "not_checked",
  },
  uses: ["def:derived-atom", "prop:separated-support-count"],
});
