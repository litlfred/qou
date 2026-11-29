import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hadron-unique",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration Hadron.unique_up_to_isotopy proves that hadrons with equal base-point coordinates and equal lists of constituent braid words are equal; equality of Hecke normal forms and braid isotopy (Markov equivalence) are not formalised." },
  ],
  title: "Uniqueness of hadrons up to braid isotopy",
  lean: { ref: "qou:QOU.Hadron.unique_up_to_isotopy",
    validation: "not_checked",
  },
  uses: [
    "prop:hadron-exists",
    "def:hecke-normal-form",
  ],
  proofs: ["prf:hadron-unique"],
  tags: ["uniqueness", "hadron", "isotopy"],
});
