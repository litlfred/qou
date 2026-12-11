import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-port-transfer-channel-calculus",
  of: "prop:two-port-transfer-channel-calculus",
  uses: [
    "prop:two-port-transfer-channel-calculus",
    "prop:kron-reduction",
  ],
  tags: ["appendix", "standard-model", "transfer-matrix", "kron-reduction"],
});
