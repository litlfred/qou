import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tarski-sign-decision-depth",
  of: "prop:tarski-sign-decision-depth",
  title: "Proof that finite-$ signs are decided at a finite birthday",
  uses: ["prop:tarski-sign-decision-depth", "def:birthday-grading", "def:sign-sequence-of-braid", "thm:conway-gonshor-sign-expansion"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): The Lean declarations prove the certificate lemmas, the window invariant, the decision lemma, the halving and the locatedness theorem over an ordered field, without `sorry` and without any locatedness hypothesis. $\\square$" },
  ],
});
