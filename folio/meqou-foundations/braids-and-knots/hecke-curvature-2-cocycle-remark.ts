import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hecke-curvature-2-cocycle-remark",
  title: "The Hecke curvature is carried by the cup-caps",
  interprets: "def:hecke-curvature-2-cocycle",
  uses: [
    "def:hecke-curvature-2-cocycle",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Reworded for the BMW form of the curvature (owner cards 2026-12-26 21:38Z \"Read it from the trace\", 21:41Z \"On the free algebra of words\", 21:51Z \"BMW trace, cup-cap depth\"; bean qou-31mb)." },
  ],
});
