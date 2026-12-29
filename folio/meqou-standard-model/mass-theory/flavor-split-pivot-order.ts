import { remark } from "../../schema/builders";

export default remark({
  label: "rem:flavor-split-pivot-order",
  title: "Why a pivot power cannot give the per-quark split ansatz",
  lean: { ref: "qou:QOU.FlavorDressing.PivotSplitOrder.ansatz_ne_pivotSplit" },
  uses: ["ident:flavor-split-aether-mass", "prop:flavor-split-aether"],
  tags: ["flavor-split", "u-d-splitting", "fitted-ansatz", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb group 15). Covers PivotSplitOrder (namespace QOU.FlavorDressing.PivotSplitOrder). Gives the three statements behind the exclusion already summarised in the Status paragraph of ident:flavor-split-aether-mass. Sorry-free; CommRing forms plus polynomials over Q." },
  ],
});
