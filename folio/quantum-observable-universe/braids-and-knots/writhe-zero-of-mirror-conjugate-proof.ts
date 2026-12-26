import { proof } from "../../schema/builders";

export default proof({
  label: "prf:writhe-zero-of-mirror-conjugate",
  title: "Proof: a braid conjugate to its mirror image has writhe zero",
  uses: ["prop:writhe-zero-of-mirror-conjugate", "def:braid-group"],
});
