import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:weight-decomposition-exists",
  examples: ["ex:weight-decomposition-su2"],
  title: "Weight projectors are complementary idempotents",
  lean: { ref: "qou:QOU.WeightDecompositionExists.weight_decomposition_exists",
    validation: "not_checked",
  },
  uses: ["def:weight-decomposition"],
  proofs: ["prf:weight-decomposition-exists"],
  tags: ["existence", "weight", "decomposition"],
});
