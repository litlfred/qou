import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:murphy-octet-q-deformed-gmo",
  title: "For the weighted Murphy operator the time orientation fixes the signs of the octet defect and of the Λ–Σ⁰ gap",
  lean: {
    ref: "qou:QOU.EightfoldWay.MurphyOctetQDeformedGmo.q_deformed_gmo_every_item",
  },
  uses: ["prop:baryon-octet-decomposition", "meqou-foundations:prop:three-fold-quantum-schur-weyl-channels"],
  cites: ["jimbo1986", "gellmann1962", "okubo1962"],
  tags: ["eightfold-way", "baryon", "mass-formula", "hecke-algebra", "lambda-sigma"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.EightfoldWay.MurphyOctetQDeformedGmo.q_deformed_gmo_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21252." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 1). Covers MurphyOctetQDeformedGmo. Inputs flagged: the time orientation χ is a premise (both recorded, neither adopted); the strange offset δ with 0 < δ is a premise; isospin-symmetric weights w_u = w_d are assumed; the weighted Murphy operator and the trace readout of masses are defined; the overall sign of the mass readout (N24) is a named choice, treated in rem:murphy-octet-register-reading. Sorry-free; CommRing, with LinearOrder and IsStrictOrderedRing for the signs." },
  ],
});
