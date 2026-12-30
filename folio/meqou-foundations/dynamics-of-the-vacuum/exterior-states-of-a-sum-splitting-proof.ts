import { proof } from "../../schema/builders";

export default proof({
  of: "prop:exterior-states-of-a-sum",
  label: "prf:exterior-states-of-a-sum",
  title: "Proof that the exterior states of a sum split",
  lean: { ref: "qou:MathlibExt.ForceOfAStrand.exterior_states_of_a_sum", validation: "leanok" },
  uses: ["prop:exterior-states-of-a-sum", "def:exterior-states-of-a-sum"],
});
