import { proof } from "../../schema/builders";

export default proof({
  label: "prf:port-cap-network-saturation",
  of: "prop:port-cap-network-saturation",
  title: "Proof of the port budget on a network of bonds",
  uses: ["prop:port-cap-network-saturation"],
  lean: {
    ref: "qou:QOU.Nuclear.PortCapNetworkSaturation.port_cap_network_package",
    validation: "leanok",
  },
});
