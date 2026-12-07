import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hadron-unique",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration Hadron.unique_up_to_isotopy proves that hadrons with equal base-point coordinates and equal lists of constituent braid words are equal; equality of Hecke normal forms and braid isotopy (Markov equivalence) are not formalised." },
    { kind: "status", date: "2026-12-07", body: "Lean now follows the statement: QOU.HadronHeckeClass.heckeClass_eq_of_nf_eq (equal normal forms, for any section nf of the evaluation map, give the same element and equal invariants), with evalWord_cancel and evalWord_braid for isotopy invariance of the Hecke class. Existence and uniqueness of the normal form is cited (Jones 1987), not reproved." },
  ],
  title: "Uniqueness of hadrons up to Hecke class",
  lean: { ref: "qou:QOU.HadronHeckeClass.heckeClass_eq_of_nf_eq",
    validation: "not_checked",
  },
  uses: [
    "prop:hadron-exists",
    "def:hecke-normal-form",
  ],
  proofs: ["prf:hadron-unique"],
  tags: ["uniqueness", "hadron", "isotopy"],
});
