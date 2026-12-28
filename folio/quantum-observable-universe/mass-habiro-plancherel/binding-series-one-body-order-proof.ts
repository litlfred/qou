import { proof } from "../../schema/builders";

export default proof({
  label: "prf:binding-series-one-body-order",
  title: "Proof that finite-rank periods with a polynomial kernel have at most one non-zero term",
  uses: ["prop:binding-series-one-body-order"],
  lean: { ref: "qou:QCalculus.PolynomialKernel.binding_series_every_item" },
});
