import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tensor-operator-triangle-selection",
  lean: {
    ref: "qou:IsSl2Triple.abs_sub_le_of_tensor",
  },
  title:
    "Weights of an irreducible image of a tensor product, and the triangle selection rule for tensor operators",
  uses: [],
  proofs: ["prf:tensor-operator-triangle-selection"],
  tags: ["selection-rules", "tensor-operators", "lie-modules", "beta-decay", "gamow-teller"],
});
