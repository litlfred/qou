import { remark } from "../../schema/builders";

export default remark({
  label: "rem:photon-representative",
  title: "The standard representative of a photon",
  tags: ["photon", "hecke-algebra", "normal-form"],
  interprets: "def:photon-chart",
  uses: ["def:photon", "def:photon-chart", "prop:photon-chart-coordinates"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Holds what def:photon and def:photon-chart do not: both keep only the term, the setting, the conditions and the notation (owner card answer 2027-01-01, relayed by the swarm manager). A single crossing represents a photon by def:photon; item 1 says when it has a form on the chart." },
  ],
});
