import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-channel-symmetric-vanishing-functional-uniqueness",
  title: "Proof of cor:two-channel-symmetric-vanishing-functional-uniqueness",
  proves: "cor:two-channel-symmetric-vanishing-functional-uniqueness",
  tags: ["two-strand", "symmetric-channel", "exclusion-channel", "functional-uniqueness"],
  uses: ["cor:two-channel-symmetric-vanishing-functional-uniqueness"],
});
