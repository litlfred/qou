import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:joint-volume-form-charges",
  title: "One joint volume form keeps the crossing relation and allows a neutral neutron",
  lean: { ref: "qou:QOU.EightfoldWay.JointVolumeForm.joint_forms_every_item" },
  uses: ["prop:separate-volume-forms-nucleon-charges", "meqou-foundations:prop:fusion-rule-semisimple"],
  tags: ["standard-model", "hypercharge", "volume-form"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.EightfoldWay.JointVolumeForm.joint_forms_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21247." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb group 14). Covers JointVolumeForm. Not claimed: that the paper should replace Λ²V ≅ 1 by an invertible object L, or that its other results survive the change. Sorry-free; CommRing." },
  ],
});
