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
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-19 General Tower Pillar T2 integration (PR #22121; top-down exhaustion, sm_assumptions = 0, fake_retirements = 0): exact cleared scaling dimensions proving [g_YM^2] = [lambda] = [y] = 0 iff d = 3 (D = 4), smooth monotonic Branch B (H_g, g = 0..6) ladder 2.232..375.328 with classical lower bound (2g+1)(2g+2), and Branch A (B_N, N = 3..9) factorial genus and coupling explosion (136.823 at B_5 to 2.645e10 at B_6 and 2.366e8680 at B_9), jointly selecting (d = 3, N = 5, g = 4).",
    },
  ],
});
