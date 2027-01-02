import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:port-cap-network-saturation",
  title: "The port budget on a network of bonds",
  lean: {
    ref: "qou:QOU.Nuclear.PortCapNetworkSaturation.port_cap_network_package",
    validation: "leanok",
  },
  tags: ["nuclear-binding"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Added on the owner card of 2027-01-02, \"Both pages, one PR\". Item 1 is the graph form of `PortSaturation.saturated_of_ge_full`, extended to nucleons of degree below the budget. Audit docs/audits/2027-01-02-nuclear-open-conjectures.md." },
  ],
});
