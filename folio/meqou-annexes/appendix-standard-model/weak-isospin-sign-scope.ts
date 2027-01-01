import { remark } from "../../schema/builders";

export default remark({
  label: "rem:weak-isospin-sign-scope",
  title: "The weak-isospin sign is independent of the generation label; what is checked and what is assumed",
  lean: { ref: "qou:QOU.EightfoldWay.LightQuarkSplitWeakIsospinAndBruhatPsl27.weakIsospin_orthogonal_to_generation_grading" },
  uses: ["prop:neutral-lepton-fixes-charges", "meqou-foundations:prop:levi-grading-fermat-cubic"],
  tags: ["standard-model", "weak-isospin", "hypercharge", "generations", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 9). Covers Part II of LightQuarkSplitWeakIsospinAndBruhatPsl27. BraidWeakIsospinSignGradingPremise has a consistency witness on the product type only. Sorry-free; CommRing." },
  ],
});
