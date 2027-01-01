import { remark } from "../../schema/builders";

export default remark({
  label: "rem:electrical-network-passive-properties",
  title: "Passive networks: potentials, effective resistance, Thomson and Foster",
  interprets: "def:electrical-network",
  cites: ["weyl1923", "lyons-peres2016"],
  uses: ["def:electrical-network"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:electrical-network (bean cldt, clarity-defn-tight): the converse voltage law, the properties of R(a,b), Thomson principle and Foster theorem, unchanged." },
  ],
});
