import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-dilogarithm-unique-sketch",
  sketch: true,
  of: "conj:q-dilogarithm-unique",
  renamedFrom: ["prf:q-dilogarithm-unique", "rem:q-dilogarithm-unique-argument"],
  title: "Uniqueness of the $q$-dilogarithm evaluation from the rank-one claim",
  uses: ["conj:q-dilogarithm-unique"],
  tags: ["partial-results", "conjecture-support"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Status (bean qou-skf0 triage, 2026-12-18): the second sentence (uniqueness of the evaluation map) follows from the first by the argument below. The missing step is the first sentence, that the solution module is free of rank one." },
    { kind: "status", date: "2026-12-08", body: "Was prf:q-dilogarithm-unique, the proof of the former prop:q-dilogarithm-unique. The block is now conj:q-dilogarithm-unique (bean qou-4vnx) because its Lean is vacuous, so this text is kept as a remark: the argument towards the conjecture, not a proof of it." },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean theorem `eval_unique_of_pentagon_rigid` takes the zero-dimensional form as a hypothesis, which is why it is not a proof of the conjecture." },
  ],
});
