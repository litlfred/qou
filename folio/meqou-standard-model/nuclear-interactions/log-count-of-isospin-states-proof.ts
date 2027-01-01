import { proof } from "../../schema/builders";

export default proof({
  label: "prf:log-count-of-isospin-states",
  of: "prop:log-count-of-isospin-states",
  title: "Proof: Two bounds for the logarithm of the number of states with given $T_z$",
  uses: ["prop:log-count-of-isospin-states"],
  lean: { ref: "qou:QOU.Nuclear.IsospinCountLogShape.log_like_weight_bounds" },
});
