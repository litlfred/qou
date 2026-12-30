import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-exponential-unique",
  title: "Uniqueness of the $q$-exponential grouplike",
  lean: { ref: "qou:QOU.QCalculus.QExponentialUnique.q_exponential_unique_every_item",
    validation: "leanok",
  },
  uses: ["prop:q-exponential-exists"],
  proofs: ["prf:q-exponential-unique"],
  tags: ["uniqueness", "q-exponential", "grouplike", "hopf-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QCalculus.QExponentialUnique.q_exponential_unique_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21259." },
    {
      kind: "status",
      date: "2026-09-06",
      body:
        "**Conditional, and previously false.** This block was backed by " +
        "`QExponential.unique_axiom`, an unconditional claim that grouplikes " +
        "agreeing on `coprod`, `counit` and `D_q` are equal. The axiom is " +
        "false: `coprod := fun x => (x, x)`, a constant counit and " +
        "`D_q := id` satisfy all three structure fields for every `e_q`. " +
        "Refuted by `QOU.QAnalysisCounterexamples.not_qExponential_unique`. " +
        "A verbatim duplicate stood in `q-exponential.lean`; both are " +
        "deleted. The live statement carries the accompanying proof's own " +
        "rigidity step, and the additivity it silently used, as explicit " +
        "hypotheses.",
      see: "docs/audits/2026-09-06-q-analysis-uniqueness-axioms-are-false.md",
    },
  ],
});
