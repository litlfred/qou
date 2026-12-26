import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:crossing-energy-second-order-discriminators",
  title: "A strange-rung ladder term breaks octet and decuplet relations at second order",
  lean: {
    ref: "qou:QOU.EightfoldWay.CrossingEnergySecondOrderDiscriminator.two_step_baryon_decuplet_and_octet_h_sq_discriminators",
  },
  uses: ["rem:meson-mass-splitting", "rem:decuplet-equal-spacing", "prop:octet-mass-formula-second-order"],
  cites: ["gellmann1962", "okubo1962"],
  tags: ["eightfold-way", "meson", "baryon", "mass-formula", "second-order"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 1). Covers CrossingEnergySecondOrderDiscriminator. Inputs flagged: the strange-rung term κ[a s + r]_q is an added model term, not derived; κ is shared between octet and decuplet by assumption; the η₈ rung weights and the singlet shift δ_mix are inputs; the step a is not selected. Sorry-free; CommRing, with LinearOrder and IsStrictOrderedRing for the sign statements." },
  ],
});
