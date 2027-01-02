import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sums-and-products-of-q-holonomic-sequences",
  of: "prop:sums-and-products-of-q-holonomic-sequences",
  title: "Proof: Sums and products of $q$-holonomic sequences",
  uses: ["prop:sums-and-products-of-q-holonomic-sequences"],
  lean: { ref: "qou:QOU.BraidsAndKnots.ConnectedSumRecurrence.isQHolonomic_mul_order" },
});
