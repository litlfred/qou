import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:charm-strange-share-generation-label",
  title: "Charm and strange carry the same generation label, so any label rule gives the anti-D meson the kaon's value, and a factorised weight is generation-blind",
  lean: { ref: "qou:QOU.StandardModel.CharmStrangeLabelCollapse.label_rule_antiD_eq_kaon" },
  uses: ["prop:quark-mass-array-rank-and-off-diagonal-isospectrality"],
  tags: ["quarks", "charm-strange", "meson", "generation-label"],
  proofs: ["prf:charm-strange-share-generation-label"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers CharmStrangeLabelCollapse (audit docs/audits/2026-12-18-mk-mpi-six-step-attack.md, attack A2). Sorry-free, no measured value." },
  ],
});
