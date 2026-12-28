import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:higgs-s5-equivariance-rules-out-both-readings",
  title: "The symmetric group on five letters has no element of order eight and the figure eight monodromy has infinite order, so neither Higgs monodromy maps injectively into Bring's symmetry",
  lean: { ref: "qou:QOU.StandardModel.HiggsS5EquivarianceTest.no_order_eight_in_S5" },
  uses: ["prop:s5-equivariant-torus-knots"],
  tags: ["s5", "bring", "monodromy", "no-go"],
  proofs: ["prf:higgs-s5-equivariance-rules-out-both-readings"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers HiggsS5EquivarianceTest. Finite group theory and an integer matrix. Sorry-free, no measured value." },
  ],
});
