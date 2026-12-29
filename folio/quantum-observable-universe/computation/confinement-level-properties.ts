import { remark } from "../../schema/builders";

export default remark({
  label: "rem:confinement-level-properties",
  title: "$q$-dependence, energy gaps, and dependence on the braid",
  interprets: "def:confinement-level",
  uses: ["def:confinement-level", "prop:confinement-level-all-braids"],
  tags: [
    "confinement",
    "filtration",
    "q-dependence",
    "magic-numbers",
    "klr",
    "brundan-kleshchev",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "The paragraph on the dependence on the braid is restated for the level read from the trace (owner card 2026-12-24 01:31Z, \"Restate on block energies\", then \"Go ahead, merge on pass\"; bean qou-31mb)." },
  ],
});
