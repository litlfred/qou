import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bar-odd-multiples-of-q-minus-q-inverse",
  title: "Proof: bar-odd functions are exactly the multiples of q − q⁻¹ by bar-even functions",
  uses: ["prop:bar-odd-multiples-of-q-minus-q-inverse"],
});
