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
  tracking: ["qou-4wjm"],
  cites: ["long1986", "bigelow2005-iwahori-hecke", "maria-queffelec2025-hecke", "krammer2002", "bigelow2001", "bharathram-birman-brendle2026-burau4"],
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
    { kind: "status", date: "2027-01-02", body: "Base field fixed to Q(q), because the map is not injective modulo 2 for n = 5. The reduction to one summand is Long 1986, as quoted by Bigelow; for n = 5 it leaves the block (3,2). Lean: MathlibExt/NormalKernels.lean, for any group in which only central elements commute with a normal subgroup that is not central; that braid groups have this property is cited." },
    { kind: "status", date: "2027-01-02", body: "Statement fixed to the braid groups and the quotient map (bean qou-4wjm). Lean QOU.StandardModel.exists_groupoid_not_embeds refutes the version for an arbitrary groupoid. The remark for n >= 6 is by hand from Krammer 2002, Theorem B, which was read in arXiv:math/0405198." },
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
