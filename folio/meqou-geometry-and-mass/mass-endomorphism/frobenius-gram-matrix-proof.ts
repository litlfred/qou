import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frobenius-gram-matrix",
  title: "Proof of Frobenius Gram matrix and dual construction in $H_3(q)$",
  uses: ["prop:frobenius-gram-matrix"],
  lean: { ref: "qou:QOU.BraidKnot.ThreeStrandGram.gram_every_item" },
});
