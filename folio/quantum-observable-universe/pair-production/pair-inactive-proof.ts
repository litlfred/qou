import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pair-inactive",
  title: "Proof of the condition for making nothing",
  uses: ["prop:pair-inactive", "prop:pair-carries-product", "prop:bent-process-bijection"],
});
