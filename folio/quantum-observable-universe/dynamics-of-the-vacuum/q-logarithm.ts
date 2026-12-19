import { definition } from "../../schema/builders";

export default definition({
  label: "def:q-logarithm",
  defines: ["q-logarithm"],
  title: "$q$-Logarithm",
  tags: ["hopf-algebra", "primitive", "q-logarithm"],
  lean: { ref: "qou:QOU.QLogarithm.inverse",
    validation: "not_checked",
  },
  uses: ["def:q-exponential"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Defining relation reworded from the composite log_q ∘ exp_q = id, which has no meaning for a primitive and a grouplike, to E_q(log_q) = exp_q in the graded completion, the relation the two proved propositions use (owner card 2026-12-15, option A \"Rewrite the definition\"; bean qou-dsvy). The Lean pointer moved from the placeholder structure QOU.QLogarithm to the proved inverse series QOU.QLogarithm.inverse. The old text is in the Recycle Bin at fsh-guts/retired-blocks/quantum-observable-universes/2026-12-15-qlog-definition-composite/." },
  ],
});
