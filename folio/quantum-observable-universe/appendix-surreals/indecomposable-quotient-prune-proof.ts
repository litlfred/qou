import { proof } from "../../schema/builders";

export default proof({
  label: "prf:indecomposable-quotient-prune",
  of: "prop:indecomposable-quotient-prune",
  title: "Proof that products vanish in the quotient by the decomposable part",
  uses: ["prop:indecomposable-quotient-prune"],
  lean: { ref: "qou:QOU.Eightfold.IndecomposableQuotient.mul_mem_decomposable" },
});
