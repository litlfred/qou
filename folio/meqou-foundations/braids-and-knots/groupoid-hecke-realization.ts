import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:groupoid-hecke-realization",
  title: "Faithful Hecke realization of the state-action groupoid",
  lean: {
    ref: "qou:QOU.StandardModel.GaugeHeckeRealization",
    validation: "not_checked",
  },
  uses: ["def:gauge-action-groupoid", "rem:hecke-algebra-from-braiding"],
  cites: ["bigelow2001"],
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
      kind: "status",
      date: "2026-12-31",
      body:
        "Pulled up to Volume 0 under bean qou-axp1 (Tranche A2) from Annex C conj:gauge-hecke-realization. Tracked by bean qou-4wjm: the Lean class GaugeHeckeRealization carries the injective monoid-homomorphism field with no instance assumed.",
    },
  ],
});
