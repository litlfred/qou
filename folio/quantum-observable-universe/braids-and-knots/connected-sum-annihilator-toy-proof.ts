import { proof } from "../../schema/builders";

export default proof({
  label: "prf:connected-sum-annihilator-toy",
  of: "prop:connected-sum-annihilator-toy",
  title: "Proof of the toy-model statements on shift annihilators and pointwise products",
  uses: ["prop:connected-sum-annihilator-toy"],
  lean: { ref: "qou:QOU.Eightfold.ConnectedSumProbe.annihilates_pointwise_mul" },
});
