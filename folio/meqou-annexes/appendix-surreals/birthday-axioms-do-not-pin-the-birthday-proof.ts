import { proof } from "../../schema/builders";

export default proof({
  label: "prf:birthday-axioms-do-not-pin-the-birthday",
  of: "thm:birthday-axioms-do-not-pin-the-birthday",
  title: "Proof that the birthday axioms bound birthday only from above",
  uses: ["thm:birthday-axioms-do-not-pin-the-birthday", "meqou-geometry-and-mass:thm:hyperreal-standard-part-transfer", "meqou-foundations:thm:surreal-conway-gonshor-expansion"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): The Lean declaration proves the independence in this form, with a single structure on $\\mathbb{R}^*$ whose birthday is $\\mathrm{birthday}_\\flat$, and the neighbouring declarations prove each of the six axioms for it and the upper bound for the naturals, all without `sorry`. $\\square$" },
  ],
});
