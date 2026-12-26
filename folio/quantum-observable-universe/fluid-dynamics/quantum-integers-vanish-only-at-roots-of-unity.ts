import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-integers-vanish-only-at-roots-of-unity",
  title: "A quantum integer vanishes at a root of unity and never at real q > 1",
  lean: { ref: "qou:QOU.EightfoldWay.WritheIndependenceGluonObjectiveAndFreezeOutDichotomy.real_saddle_clearedQInt_strictly_positive_and_increasing" },
  proofs: ["prf:quantum-integers-vanish-only-at-roots-of-unity"],
  uses: ["rem:tv-rt-string-net-root-of-unity-only"],
  tags: ["root-of-unity", "quantum-integer", "truncation", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 8). Covers Section 3 of WritheIndependenceGluonObjectiveAndFreezeOutDichotomy (beans qou-qhrw, qou-db6w). HighActionFreezeOutMechanismPremise has no declared instance. Sorry-free." },
  ],
});
