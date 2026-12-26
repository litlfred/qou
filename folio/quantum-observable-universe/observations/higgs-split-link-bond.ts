import { remark } from "../../schema/builders";

export default remark({
  label: "rem:higgs-split-link-bond",
  title: "The free strand of the split Higgs-lead word carries one forced Brunnian bond",
  lean: { ref: "qou:QOU.StandardModel.HiggsSplitLinkBond.fig8Split_mutual" },
  uses: ["prop:higgs-knot-candidate-tests"],
  cites: ["barnatan1995", "birman1974"],
  tags: ["higgs", "split-link", "brunnian", "braid-word"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C). Covers HiggsSplitLinkBond (audit docs/audits/2026-12-04-electroweak-gap-map.md section 7d). The energy identity is stated over a field. Sorry-free." },
  ],
});
