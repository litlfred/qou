import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tensor-operator-triangle-selection",
  of: "prop:tensor-operator-triangle-selection",
  title: "Proof of the weight bound for irreducible images of tensor products and of the triangle selection rule",
  uses: ["prop:tensor-operator-triangle-selection"],
  lean: {
    ref: "qou:LieModule.abs_sub_le_of_isIrreducible",
  },
});
