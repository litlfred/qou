import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:surface-state-sum-depends-on-genus",
  title: "A channel sum over a cell decomposition of a surface depends only on the genus",
  lean: { ref: "qou:QOU.EightfoldWay.StateSumLatticeGaugeFrobeniusAndBringWeierstrass.state_sum_every_item" },
  proofs: ["prf:surface-state-sum-depends-on-genus"],
  uses: ["rem:lattice-qcd-from-qou"],
  cites: ["migdal1975", "rusakov1990", "fukuma-hosono-kawai1994"],
  tags: ["brings-surface", "state-sum", "lattice-gauge", "pachner-moves"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.EightfoldWay.StateSumLatticeGaugeFrobeniusAndBringWeierstrass.state_sum_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21247." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 8). Covers Section 1 of StateSumLatticeGaugeFrobeniusAndBringWeierstrass (bean qou-1puy). Sorry-free; CommRing." },
  ],
});
