import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:shell-average-order-width-free",
  title: "Every order and width of a finite shell average fits the premises",
  lean: { ref: "qou:QOU.Nuclear.SmoothingOrderWidthFree.order_width_free" },
  uses: ["conj:folded-yukawa-shell-term"],
  proofs: ["prf:shell-average-order-width-free"],
  tags: ["nuclear-binding", "shell-structure", "model-choice"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Bean qou-5rnm. Lean, sorry-free, over an ordered commutative ring. The average is a finite one with integer weights, not the production weight (a Gaussian times a polynomial). Selected numbers: order 4 and width 6/5." },
  ],
});
