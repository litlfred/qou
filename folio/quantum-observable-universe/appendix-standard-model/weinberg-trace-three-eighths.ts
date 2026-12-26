import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weinberg-trace-three-eighths",
  title: "A weighted trace keeps sin²θ_W = 3/8 exactly when colour is normalised and the states are normalised",
  lean: { ref: "qou:QOU.StandardModel.WeinbergQTraceNoGo.colour_normalised_deviation" },
  uses: ["thm:weinberg-rg-and-strange-meson-channel"],
  tags: ["electroweak", "weinberg-angle", "weighted-trace", "commutative-ring"],
  proofs: ["prf:weinberg-trace-three-eighths"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers WeinbergQTraceNoGo. Commutative ring, division-free; charges cleared by 36. Sorry-free, no measured value." },
  ],
});
