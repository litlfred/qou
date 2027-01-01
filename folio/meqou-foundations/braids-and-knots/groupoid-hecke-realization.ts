import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:groupoid-hecke-realization",
  renamedFrom: ["conj:gauge-hecke-realization"],
  title: "Faithful Hecke realization of the gauge action groupoid",
  lean: {
    ref: "qou:QOU.StandardModel.GaugeHeckeRealization",
    validation: "not_checked",
  },
  uses: ["def:gauge-action-groupoid", "rem:hecke-algebra-from-braiding"],
  cites: ["bigelow2001", "bharathram-birman-brendle2026-burau4"],
  tags: ["hecke-algebra", "braid-groupoid", "faithfulness", "open-problem"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/eightfold_gaugehecke_rgscale_tritangents_probe.py",
    witness:
      "computations/eightfold_way/eightfold-gaugehecke-rgscale-tritangents.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-09",
      body: "As formalised in Lean (sibling `.lean`), the minimal class `GaugeHeckeRealization` asks for some injective monoid homomorphism into `H`, while the canonical braid-quotient reading is formalised separately.",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-4wjm. Primary conjecture with no instance assumed: `GaugeHeckeRealization` carries the embedding claim as a quantified field, and providing an instance for the state groupoid into `H_n(q)` is the open derivation.",
    },
  ],
});
