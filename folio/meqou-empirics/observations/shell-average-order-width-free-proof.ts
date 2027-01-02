import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shell-average-order-width-free",
  of: "prop:shell-average-order-width-free",
  title: "Proof: Every order and width of a finite shell average fits the premises",
  uses: ["prop:shell-average-order-width-free", "conj:folded-yukawa-shell-term"],
  lean: { ref: "qou:QOU.Nuclear.SmoothingOrderWidthFree.order_width_free" },
});
