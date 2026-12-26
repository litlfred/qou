import { proof } from "../../schema/builders";

export default proof({
  label: "prf:obstruction-class-forces-complex-type",
  of: "prop:obstruction-class-forces-complex-type",
  title: "Proof that a non-trivial obstruction class forbids self-duality",
  uses: ["prop:obstruction-class-forces-complex-type"],
  lean: { ref: "qou:QOU.Eightfold.ObstructionH2.cls_eq_zero_of_cohomologous_neg" },
});
