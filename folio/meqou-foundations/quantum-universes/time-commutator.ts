import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:time-commutator",
  title: "The commutator of time with multiplication",
  tags: ["category-theory", "braid", "twist", "time"],
  lean: {
    ref: "qou:CategoryTheory.TimeCommutator.commutator_statement",
    validation: "not_checked",
  },
  uses: ["def:time-difference", "def:categorical-time", "prop:categorical-time-calculus", "prop:time-difference-calculus"],
  proofs: ["prf:time-commutator"],
  cites: [],
  authorNotes: [
    { kind: "note", date: "2026-12-29", body: "Added on the owner's card of 2026-12-29 14:39Z, option \"Remark plus commutator rule\". The commutator [T, L_a] is `CategoryTheory.TimeCommutator.timeComm`." },
  ],
});
