import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pion-typed-crossing-traces",
  title: "Pion traces of the typed crossing words: mirror acts as bar, and the C-average",
  lean: { ref: "qou:QOU.EightfoldWay.PionTypedCrossing.tr_piMinus_eq_bar_piPlus" },
  uses: ["def:typed-crossing-operator", "def:mass-identity", "rem:meson-mass-splitting"],
  tags: ["eightfold-way", "meson", "pion", "typed-crossing", "charge-conjugation"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 2). Covers PionTypedCrossingReduction (namespace QOU.EightfoldWay.PionTypedCrossing). Inputs flagged: q, q^2 + 1, q^{-2} + 1 and 2 units where used; the two properties of the reduction P (C-blind, fixes C-symmetric inputs) are premises. The module docstring says tr pi+ differs from tr pi- unless q^4 = 1; Lean proves only the difference formula, so the prose states that. Sorry-free; commutative ring." },
  ],
});
