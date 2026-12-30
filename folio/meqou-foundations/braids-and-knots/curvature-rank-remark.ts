import { remark } from "../../schema/builders";

export default remark({
  label: "rem:curvature-rank-remark",
  title: "Curvature-rank as cup-cap depth",
  interprets: "def:curvature-rank",
  uses: [
    "def:curvature-rank",
    "def:hecke-curvature-2-cocycle",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Reworded for the cup-cap reading of the curvature rank (owner cards 2026-12-26 21:38Z \"Read it from the trace\", 21:41Z \"On the free algebra of words\", 21:51Z \"BMW trace, cup-cap depth\"; bean qou-31mb)." },
  ],
});
