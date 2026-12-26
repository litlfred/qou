import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chiral-mass-laws-content",
  title: "What the leading pion and kaon mass laws say, and where their form comes from",
  lean: {
    ref: "qou:QOU.EightfoldWay.PionKaonMassLaws.laws_iff",
  },
  uses: ["conj:chiral-light-quark-mass-laws"],
  tags: ["eightfold-way", "meson", "mass-law", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb group 8). Covers PionKaonMassLaws (statement and proof). Sorry-free; no measured value." },
  ],
});
