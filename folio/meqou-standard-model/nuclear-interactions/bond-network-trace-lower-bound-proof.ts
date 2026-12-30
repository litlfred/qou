import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bond-network-trace-lower-bound",
  of: "prop:bond-network-trace-lower-bound",
  title: "Proof: A network of nucleons with cup–cap bonds and at most one bond per strand keeps a definite share of the free trace at $q = 1$",
  uses: ["prop:bond-network-trace-lower-bound"],
  lean: { ref: "qou:QOU.Nuclear.BondNetwork.bond_network_every_item" },
});
