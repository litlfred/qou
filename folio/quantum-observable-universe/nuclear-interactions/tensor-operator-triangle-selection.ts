import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tensor-operator-triangle-selection",
  lean: {
    ref: "qou:LieModule.abs_sub_le_of_isIrreducible",
  },
  title:
    "Weights of an irreducible image of a tensor product, and the triangle selection rule for tensor operators",
  uses: [],
  cites: ["fulton-harris1991"],
  proofs: ["prf:tensor-operator-triangle-selection"],
  tags: ["selection-rules", "tensor-operators", "lie-modules", "beta-decay", "gamow-teller"],
});
