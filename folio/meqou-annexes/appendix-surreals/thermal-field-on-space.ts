import { remark } from "../../schema/builders";

export default remark({
  label: "rem:thermal-field-on-space",
  title: "The thermal field on three-dimensional space",
  interprets: "prop:os-reflection-positivity-from-reeb",
  uses: [
    "prop:os-reflection-positivity-from-reeb",
    "meqou-foundations:def:reeb-thermal-circle",
  ],
  cites: [
    "chen-junge2023",
    "osterwalder1973",
    "osterwalder1975",
    "glimm1981",
  ],
  tags: [
    "osterwalder-schrader",
    "reflection-positivity",
    "reeb",
    "euclidean-field",
    "open-problem",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "By hand: the limit of lattices, and the limit to R^4, which stays open. The Lean statement is the one for a set of sites. Lean for the failure of the contraction property: QOU/Core/ThermalCircleNotLine.lean." },
  ],
});
