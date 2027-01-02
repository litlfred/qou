import { proof } from "../../schema/builders";

export default proof({
  label: "prf:network-response-elimination",
  of: "prop:network-response-elimination",
  title: "Proof of elimination in any order",
  uses: ["prop:network-response-elimination", "def:electrical-network"],
  lean: { ref: "qou:QOU.QuantumNetworks.network_response_elimination" },
});
