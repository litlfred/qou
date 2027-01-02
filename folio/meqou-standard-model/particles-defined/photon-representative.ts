import { remark } from "../../schema/builders";

export default remark({
  label: "rem:photon-representative",
  title: "The standard representative of a photon",
  tags: ["photon", "hecke-algebra", "normal-form"],
  interprets: "def:photon-chart",
  uses: ["def:photon", "def:photon-chart", "prop:photon-chart-coordinates"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Moved word for word from def:photon, which keeps only the term, the setting, the conditions and the notation (owner card answer 2027-01-01, relayed by the swarm manager). No change of mathematics." },
  ],
});
