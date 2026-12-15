import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-heat-equation-exists-argument",
  renamedFrom: ["prf:q-heat-equation-exists"],
  title: "Heuristic for the formal solution of the $q$-heat equation",
  uses: ["conj:q-heat-equation-exists"],
  tags: ["partial-results", "conjecture-support"],
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Was prf:q-heat-equation-exists, the proof of the former prop:q-heat-equation-exists. The block is now conj:q-heat-equation-exists (bean qou-q8wh) because its Lean is vacuous, so this text is kept as a remark: the argument towards the conjecture, not a proof of it." },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «this is the content of the conjecture, and it is not yet formalised.»" },
  ],
});
