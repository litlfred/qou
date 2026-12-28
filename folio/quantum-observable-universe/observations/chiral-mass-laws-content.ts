import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chiral-mass-laws-content",
  title: "What the leading pion and kaon mass laws say, and where their form comes from",
  lean: {
    ref: "qou:QOU.EightfoldWay.PionKaonMassLaws.chiral_mass_laws_every_item",
  },
  uses: ["conj:chiral-light-quark-mass-laws"],
  tags: ["eightfold-way", "meson", "mass-law", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.EightfoldWay.PionKaonMassLaws.chiral_mass_laws_every_item (QOU/EightfoldWay/ChiralMassLawsEveryItem.lean); before, it named laws_iff only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-8imb group 8). Covers PionKaonMassLaws (statement and proof). Sorry-free; no measured value." },
  ],
});
