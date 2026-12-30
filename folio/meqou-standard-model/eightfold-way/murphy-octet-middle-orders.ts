import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:murphy-octet-middle-orders",
  title: "In every flavour order tested the orientation fixes the Λ–Σ⁰ order, but the octet sign lock fails in two of them",
  lean: {
    ref: "qou:QOU.EightfoldWay.MurphyOctetMiddleOrders.murphy_orders_every_item",
  },
  uses: ["prop:murphy-octet-q-deformed-gmo"],
  cites: ["jimbo1986", "lusztig1993"],
  tags: ["eightfold-way", "baryon", "mass-formula", "hecke-algebra", "lambda-sigma", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.EightfoldWay.MurphyOctetMiddleOrders.murphy_orders_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21251." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 1). Covers MurphyOctetMiddleOrders. Inputs flagged: as for prop:murphy-octet-q-deformed-gmo (time orientation χ and strange offset 0 < δ are premises, isospin-symmetric weights, the Murphy operator and the trace readout are defined); the isospin tables are defined, checked to intertwine the braiding, and derived from the action of U_q(sl₃) on words: `QOU/Core/QuantumGroupWords.lean` (relations and root vectors, for any set of letters) and `QOU/EightfoldWay/MurphyOctetRootVectors.lean` (the eight tables), bean qou-rvtb. Sorry-free; CommRing, with LinearOrder and IsStrictOrderedRing for the signs." },
  ],
});
