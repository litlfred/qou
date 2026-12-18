import { remark } from "../../schema/builders";

export default remark({
  interprets: "lem:topological-mass-cat-descended",
  label: "rem:topological-mass-cat-descended-mass-reading",
  title: "Reading the descended trace as the base-level mass (open)",
  uses: ["lem:topological-mass-cat-descended", "def:mass-identity"],
  tags: ["descent", "categorical-trace", "mass", "open-problem"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Split out of lem:topological-mass-cat-descended by the result-completeness drain (owner standing rule 2026-12-11, rule 3). Tracked by bean qou-y6b1." },
    { kind: "note", date: "2026-12-14", body: "The two unproved steps are tracked by bean qou-y6b1 (moved from prose)." },
  ],
});
