import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Made conditional (owner card 2026-12-11, \"Apply all\"): the image hypothesis (every new support word is a product u c v of support words, |supp C| <= 2, |supp N_{k+1}| <= 6), which the Lean inductive_gb_reduction_bound takes as hstep, is now in the statement; the bound min(6*12^(k-1), n!) is proved from it. That separated supports imply the image hypothesis is explained after the proof but is not formalised (no Hecke-algebra model in the Lean).",
    },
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
  uses: ["def:derived-atom"],
});
