import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:q-dilogarithm-unique",
  proofs: ["prf:q-dilogarithm-unique-sketch"],
  renamedFrom: ["prop:q-dilogarithm-unique"],
  tracking: ["qou-4vnx"],
  title: "Uniqueness of the $q$-dilogarithm evaluation up to normalisation",
  lean: { ref: "qou:QOU.QDilogarithm.eval_unique_of_pentagon_rigid",
    validation: "not_checked",
  },
  uses: ["def:q-dilogarithm", "prop:q-dilogarithm-exists"],
  tags: ["uniqueness", "q-dilogarithm"],
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Restated as a conjecture (result-completeness case b, bean qou-4vnx) after the proof-narrative-lean-equiv review by agent:rc-drain-nz-2026-12-07 found the Lean vacuous: the hypothesis pentagon_rigid of QDilogarithm.eval_unique_of_pentagon_rigid is self-assuming (Li2_eval itself solves the five-term relation, so it forces Li2_eval = 0); the substantive claim is that the solution space is one-dimensional and a normalisation fixes the evaluation map. The Lean is kept as partial progress and the conditional reduction as prf:q-dilogarithm-unique-sketch." },
    {
      kind: "status",
      date: "2026-09-06",
      body:
        "**Conditional, and previously false.** This block was backed by " +
        "`QDilogarithm.unique_axiom`, which concluded `L1.Li2.1 = L2.Li2.1` " +
        "from agreement of `log_q`, `mul`, `compl` and `div`. The axiom is " +
        "false: `Li2` is not mentioned by the structure's `pentagon` field " +
        "-- the pentagon constrains `Li2_eval`, a different field -- so " +
        "`Li2` is free data. Refuted by " +
        "`QOU.QAnalysisCounterexamples.not_qDilogarithm_unique`. A verbatim " +
        "duplicate of the axiom stood in `q-dilogarithm.lean`; both are " +
        "deleted. The live statement concludes about `Li2_eval` and carries " +
        "the accompanying proof's one-dimensionality step as an explicit " +
        "`pentagon_rigid` hypothesis.",
      see: "docs/audits/2026-09-06-q-analysis-uniqueness-axioms-are-false.md",
    },
  ],
});
