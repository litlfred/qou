import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:gauge-hecke-realization",
  title: "Hecke realization of the gauge symmetry",
  lean: {
    ref: "qou:QOU.StandardModel.GaugeHeckeRealization",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:conj:groupoid-hecke-realization",
    "meqou-foundations:def:gauge-action-groupoid",
    "meqou-foundations:rem:hecke-algebra-from-braiding",
  ],
  cites: ["bigelow2001"],
  tags: [
    "appendix",
    "standard-model",
    "hecke-algebra",
    "gauge-theory",
    "open-problem",
  ],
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
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): As formalised in Lean, the minimal class asks for some injective homomorphism into H, while the canonical braid-quotient reading is formalised separately." },
    { kind: "status", date: "2026-12-07", body: "Tracked by bean qou-4wjm (open work on this conjecture)." },
    {
      kind: "status",
      date: "2026-07-31",
      body:
        "**Primary conjecture, no instance.** The Lean class " +
        "`GaugeHeckeRealization` carries the embedding claim as a " +
        "quantified field; no instance is provided for the intended " +
        "instantiation (knot-state groupoid into $H_n(q)$) — providing " +
        "one *is* the open derivation. The braid-to-Hecke quotient " +
        "itself is standard and not part of the conjecture.",
    },
  ],
});
