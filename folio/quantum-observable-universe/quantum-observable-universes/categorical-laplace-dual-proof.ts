import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-laplace-dual",
  of: "prop:categorical-laplace-dual",
  title: "Proof that the transform is multiplicative on moment sequences",
  lean: { ref: "qou:QOU.Core.LaplaceProductObstruction.dual_laplace_every_item" },
  uses: ["prop:categorical-laplace-dual"],
});
