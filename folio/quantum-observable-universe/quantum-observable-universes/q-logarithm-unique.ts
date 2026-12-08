import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:q-logarithm-unique",
  renamedFrom: ["prop:q-logarithm-unique"],
  tracking: ["qou-y3q5"],
  title: "Uniqueness of the $q$-logarithm primitive",
  lean: { ref: "qou:QOU.QLogarithm.unique_of_prim_rigid",
    validation: "not_checked",
  },
  uses: ["def:q-logarithm", "def:q-exponential", "conj:q-logarithm-exists"],
  tags: ["uniqueness", "q-logarithm", "primitive", "hopf-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Restated as a conjecture (result-completeness case b, bean qou-y3q5) after the proof-narrative-lean-equiv review by agent:rc-drain-nz-2026-12-07 found the Lean vacuous: the hypothesis prim_rigid of QLogarithm.unique_of_prim_rigid is self-assuming (log_q itself meets its antecedents, so it forces log_q = 0) and primitivity is encoded as coprod x = (x, x) rather than Delta x = x (x) 1 + 1 (x) x; the Lean is kept as partial progress and the conditional reduction as rem:q-logarithm-unique-argument." },
    {
      kind: "status",
      date: "2026-09-06",
      body:
        "**Conditional, and previously false.** This block was backed by " +
        "`QLogarithm.unique_axiom`, an unconditional claim that primitives " +
        "agreeing on `coprod`, `counit` and `one` are equal. The axiom is " +
        "false: `coprod := fun x => (x, x)` satisfies both primitivity " +
        "fields and a constant zero counit satisfies `counit_eq_zero`, for " +
        "every `log_q`. Refuted by " +
        "`QOU.QAnalysisCounterexamples.not_qLogarithm_unique`. The live " +
        "statement carries the accompanying proof's Milnor-Moore rigidity " +
        "step, and the additivity it silently used, as explicit hypotheses.",
      see: "docs/audits/2026-09-06-q-analysis-uniqueness-axioms-are-false.md",
    },
  ],
});
