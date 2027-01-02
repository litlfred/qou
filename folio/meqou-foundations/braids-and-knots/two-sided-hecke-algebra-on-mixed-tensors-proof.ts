import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-sided-hecke-algebra-on-mixed-tensors",
  of: "prop:two-sided-hecke-algebra-on-mixed-tensors",
  title: "Proof: Strands in both directions: the two-sided Hecke algebra on mixed tensor space",
  uses: ["prop:two-sided-hecke-algebra-on-mixed-tensors"],
  lean: { ref: "qou:QOU.SchurWeyl.MixedTensor.act_surjective" },
});
