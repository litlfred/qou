import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:separate-volume-forms-nucleon-charges",
  title: "Two separate volume forms allow no neutral neutron beside a charged proton",
  lean: { ref: "qou:QOU.EightfoldWay.JointVolumeForm.separate_forms_every_item" },
  uses: ["meqou-foundations:def:quantum-observable-universe", "meqou-standard-model:def:flavoured-quantum-observable-universe", "prop:neutral-lepton-fixes-charges"],
  tags: ["standard-model", "hypercharge", "volume-form", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.EightfoldWay.JointVolumeForm.separate_forms_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21247." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb group 14). Covers ChargeVersusVolumeForms. Reads the two volume forms of the definitions as preserved by every additive charge; which reading the paper adopts is not decided here. Sorry-free; CommRing." },
  ],
});
