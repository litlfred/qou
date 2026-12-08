import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-logarithm-unique-argument",
  renamedFrom: ["prf:q-logarithm-unique"],
  title: "Uniqueness of the $q$-logarithm: what additivity gives, and the one-variable model",
  uses: ["conj:q-logarithm-unique", "prop:q-exponential-exists"],
  tags: ["partial-results", "conjecture-support"],
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Was prf:q-logarithm-unique, the proof of the former prop:q-logarithm-unique. The block is now conj:q-logarithm-unique (bean qou-y3q5) because its Lean is vacuous, so this text is kept as a remark: the argument towards the conjecture, not a proof of it." },
  ],
});
