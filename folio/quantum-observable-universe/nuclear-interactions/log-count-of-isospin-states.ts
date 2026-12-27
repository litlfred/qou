import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:log-count-of-isospin-states",
  title: "Two bounds for the logarithm of the number of states with given $T_z$",
  lean: { ref: "qou:QOU.Nuclear.IsospinCountLogShape.log_like_weight_bounds" },
  proofs: ["prf:log-count-of-isospin-states"],
  uses: ["prop:level-3a-two-row-isobaric-parabola"],
  tags: ["isospin", "multiplicity", "binomial"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, level-filling cluster). Lean, sorry-free: `IsospinCountLogShape.log_like_weight_bounds`; one step is `log_like_step`, the formula with 6A is `scale_eq`. The case of the real logarithm is `log_weight_bounds` in `QOU.Transcendental.Nuclear.IsospinCountLogShapeReal.LogWeightBounds`." },
  ],
});
