import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:higgs-chain-h-order",
  title: "Under the chain reading, a degree-k Higgs monomial starts at order h^k with coefficient 4^k",
  lean: { ref: "qou:QOU.StandardModel.Sm36HiggsChainOrder.chain_order" },
  uses: ["def:higgs-bidoublet-vacuum"],
  tags: ["higgs", "hecke-algebra", "h-order", "named-premise"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers Sm36HiggsChainOrder (issue #14066, SM-36 rows 22–23; chain placement approved as an N-table row 2026-12-13). The Reading class HiggsChainReading has no instance. Coefficients and couplings are not derived. Sorry-free, no measured value." },
  ],
});
