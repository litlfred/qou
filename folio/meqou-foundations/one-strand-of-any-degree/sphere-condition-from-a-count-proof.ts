import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sphere-condition-from-a-count",
  title: "Proof that the number of regions is enough",
  uses: ["thm:sphere-condition-from-a-count"],
});
