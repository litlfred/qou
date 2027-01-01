import { proof } from "../../schema/builders";

export default proof({
  label: "prf:s5-index-five-subgroups-are-point-stabilisers",
  of: "prop:s5-index-five-subgroups-are-point-stabilisers",
  title: "Proof: Index-five subgroups of S₅ are point stabilisers",
  uses: ["prop:s5-index-five-subgroups-are-point-stabilisers"],
  lean: {
    ref: "qou:QOU.StandardModel.IndexFive.eq_stab_of_index_five",
  },
});
