import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-dilogarithm-unique-argument",
  renamedFrom: ["prf:q-dilogarithm-unique"],
  title: "Reduction of uniqueness of the $q$-dilogarithm evaluation to five-term rigidity",
  uses: ["conj:q-dilogarithm-unique"],
  tags: ["partial-results", "conjecture-support"],
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Was prf:q-dilogarithm-unique, the proof of the former prop:q-dilogarithm-unique. The block is now conj:q-dilogarithm-unique (bean qou-4vnx) because its Lean is vacuous, so this text is kept as a remark: the argument towards the conjecture, not a proof of it." },
  ],
});
