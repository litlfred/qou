import { proof } from "../../schema/builders";

export default proof({
  label: "prf:negative-degree-coupling-inverts-masses",
  of: "prop:negative-degree-coupling-inverts-masses",
  title: "Proof of when nonzero dimensionless couplings are units, a nonzero negative-degree coupling makes every nonzero positive-degree coupling invertible",
  lean: { ref: "qou:QOU.StandardModel.N63NegativeCouplingUnit.no_negative_of_nonunit" },
  uses: ["prop:negative-degree-coupling-inverts-masses"],
});
