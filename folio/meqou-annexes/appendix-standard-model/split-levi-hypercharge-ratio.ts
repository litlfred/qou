import { remark } from "../../schema/builders";

export default remark({
  label: "rem:split-levi-hypercharge-ratio",
  title: "The joint volume form and the nucleon charges",
  lean: { ref: "qou:QOU.EightfoldWay.SplitLeviPointedLine.joint_form_hypercharge_ratio" },
  uses: ["prop:joint-volume-form-charges", "prop:separate-volume-forms-nucleon-charges"],
  cites: ["joyal1993"],
  tags: ["standard-model", "hypercharge", "volume-form", "braiding"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb group 14). Covers SplitLeviPointedLine. The gamma-W one-loop coefficient polynomial twoGammaAmp is taken as a definition from the standard calculation; the remark records only its algebra. Sorry-free; CommRing." },
  ],
});
