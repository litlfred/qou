import { proof } from "../../schema/builders";

export default proof({
  label: "prf:filtered-ring-noetherian",
  title: "Proof: a filtered ring with left Noetherian associated graded ring is left Noetherian",
  uses: ["prop:filtered-ring-noetherian"],
});
