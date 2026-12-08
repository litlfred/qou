import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-logarithm-unique-argument",
  renamedFrom: ["prf:q-logarithm-unique"],
  title: "Reduction of uniqueness of the $q$-logarithm to primitive rigidity",
  uses: ["conj:q-logarithm-unique"],
  tags: ["partial-results", "conjecture-support"],
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Was prf:q-logarithm-unique, the proof of the former prop:q-logarithm-unique. The block is now conj:q-logarithm-unique (bean qou-y3q5) because its Lean is vacuous, so this text is kept as a remark: the argument towards the conjecture, not a proof of it." },
  ],
});
