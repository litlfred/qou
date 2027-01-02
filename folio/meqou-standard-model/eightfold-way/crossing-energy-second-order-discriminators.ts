import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:crossing-energy-second-order-discriminators",
  title: "A strange-rung ladder term breaks octet and decuplet relations at second order",
  lean: {
    ref: "qou:QOU.EightfoldWay.CrossingEnergySecondOrderDiscriminator.crossing_energy_second_order_discriminators",
  },
  uses: ["rem:meson-mass-splitting", "rem:decuplet-equal-spacing", "prop:octet-mass-formula-second-order"],
  cites: ["gellmann1962", "okubo1962"],
  tags: ["eightfold-way", "meson", "baryon", "mass-formula", "second-order"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 1). Covers CrossingEnergySecondOrderDiscriminator. Inputs flagged: the strange-rung term κ[a s + r]_q is an added model term, not derived; κ is shared between octet and decuplet by assumption; the η₈ rung weights and the singlet shift δ_mix are inputs; the step a is not selected. Sorry-free; CommRing, with LinearOrder and IsStrictOrderedRing for the sign statements." },
    { kind: "status", date: "2026-12-26", body: "fix7 j1 (review y1 FAIL: lean.ref carried item 3 only). Added the bundle theorem crossing_energy_second_order_discriminators, which conjoins firstOrder_joint_blindness (item 1), unit_step_baryon_decuplet_and_octet_discriminators (2), two_step_baryon_decuplet_and_octet_h_sq_discriminators (3), meson_qCheb_gmo_h_sq_and_singlet_mixing (4), and crossingH_and_loopD_strict_pos + qCheb_pos_and_strictMono_of_gt_two + qCheb_second_order_discriminators_nonzero (5, under LinearOrder + IsStrictOrderedRing). lean.ref repointed to it; axioms propext/Classical.choice/Quot.sound. Item 5 now says 'linearly and strictly ordered' to match the Lean hypotheses." },
  ],
});
