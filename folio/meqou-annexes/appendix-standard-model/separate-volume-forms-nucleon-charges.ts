import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:separate-volume-forms-nucleon-charges",
  title: "Two separate volume forms allow no neutral neutron beside a charged proton",
  lean: { ref: "qou:QOU.EightfoldWay.ChargeVersusVolumeForms.separate_volume_forms" },
  uses: ["meqou-foundations:def:quantum-observable-universe", "meqou-standard-model:def:flavoured-quantum-observable-universe", "prop:neutral-lepton-fixes-charges"],
  tags: ["standard-model", "hypercharge", "volume-form", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb group 14). Covers ChargeVersusVolumeForms. Reads the two volume forms of the definitions as preserved by every additive charge; which reading the paper adopts is not decided here. Sorry-free; CommRing." },
  ],
});
