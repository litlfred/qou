import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gluon-candidate-trace-order",
  title: "Crossing number and trace size choose different stabiliser words",
  lean: { ref: "qou:QOU.EightfoldWay.WritheIndependenceGluonObjectiveAndFreezeOutDichotomy.gluon_candidates_strict_trace_ordering_dichotomy" },
  proofs: ["prf:gluon-candidate-trace-order"],
  uses: ["rem:gluon-stabiliser-ledger"],
  tags: ["gluon", "markov-trace", "operator-selection", "braid-word"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 8). Covers Section 2 of WritheIndependenceGluonObjectiveAndFreezeOutDichotomy (bean qou-v5fp). GluonSelectionObjectivePremise has no declared instance. Sorry-free." },
  ],
});
