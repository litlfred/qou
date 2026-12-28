import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weighted-traces-keep-three-eighths",
  title: "Weighted traces of the squared isospin and charge on one generation keep the ratio three eighths when the weights satisfy one linear balance",
  lean: { ref: "qou:QOU.StandardModel.WeinbergQTraceNoGo.colour_normalised_deviation" },
  uses: ["prop:neutral-lepton-fixes-charges", "conj:weinberg-angle-categorical"],
  tags: ["weinberg-angle", "trace", "generation", "no-go"],
  proofs: ["prf:weighted-traces-keep-three-eighths"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 1). Covers WeinbergQTraceNoGo. Any commutative ring. Sorry-free, no measured value." },
  ],
});
