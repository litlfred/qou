import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-logarithm-exists-argument",
  renamedFrom: ["prf:q-logarithm-exists"],
  title: "Argument for the $q$-logarithm as the inverse series of $\\exp_q$ (not yet formalised)",
  uses: ["conj:q-logarithm-exists"],
  tags: ["partial-results", "conjecture-support"],
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Was prf:q-logarithm-exists, the proof of the former prop:q-logarithm-exists. The block is now conj:q-logarithm-exists (bean qou-6o9r) because its Lean is vacuous, so this text is kept as a remark: the argument towards the conjecture, not a proof of it." },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration `QLogarithm.exists_in_shuffle_hopf` proves only that the record `QLogarithm` is inhabited, by a degenerate witness; the inverse series constructed here is not formalised. The argument is complete; the statement stays a conjecture until it is formalised." },
  ],
});
