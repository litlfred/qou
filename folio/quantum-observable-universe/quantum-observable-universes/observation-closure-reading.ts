import { remark } from "../../schema/builders";

export default remark({
  label: "rem:observation-closure-reading",
  title: "Observations are read out through closed diagrams",
  tags: ["observation", "closure", "trace", "interpretation"],
  interprets: "def:observation",
  uses: ["def:observation", "def:probe-increment", "thm:categorical-trace-properties", "prop:closed-diagram-observer-independence"],
  authorNotes: [
    { kind: "note", date: "2026-12-10", body: "Owner card 2026-12-10, verbatim option: \"Observation-closure reading as remark\". Tracking bean qou-o2cr. Interpretation only; every mathematical step cited is proved in Volume I." },
  ],
});
