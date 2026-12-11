import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-heat-equation-unique-argument",
  renamedFrom: ["prf:q-heat-equation-unique"],
  title: "Argument for well-posedness of the $q$-heat equation on each $V_j$ (not yet formalised)",
  uses: ["conj:q-heat-equation-unique"],
  tags: ["partial-results", "conjecture-support"],
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Was prf:q-heat-equation-unique, the proof of the former prop:q-heat-equation-unique. The block is now conj:q-heat-equation-unique (bean qou-mpxa) because its Lean is vacuous, so this text is kept as a remark: the argument towards the conjecture, not a proof of it." },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The argument is complete; the statement stays a conjecture until it is formalised, because the Lean declaration it cites does not reach the initial-value problem." },
  ],
});
