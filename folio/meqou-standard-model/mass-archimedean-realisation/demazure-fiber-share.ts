import { remark } from "../../schema/builders";

export default remark({
  label: "rem:demazure-fiber-share",
  title: "The Demazure-fiber functional below the longest element: a $q$-weighted share",
  interprets: "meqou-foundations:prop:demazure-fiber-principal-specialisation",
  uses: ["meqou-foundations:prop:demazure-fiber-principal-specialisation", "prop:demazure-standard-columns", "prop:demazure-character-formula"],
  tags: ["demazure", "crystal", "markov-trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Demazure's character formula is proved (prop:demazure-character-formula), so nothing in this remark is cited any more. The dimension of the irreducible module V(lambda) is replaced by the rank of V_{w_0}(lambda)." },
    { kind: "status", date: "2026-12-23", body: "The share in (0,1], its monotonicity and the count at q = 1 are now proved (prop:demazure-standard-columns). Still cited: Demazure's character formula, which reads the count as the dimension of the Demazure module." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split from prop:demazure-fiber-markov-trace by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rules 3 and 4). The Lean demazure_at_w0_equals_y_lambda proves only the saturation at w_0; the share in (0,1], its q = 1 limit (which rest on the cited Demazure crystal description) and the LP/SDP bound sentence moved here.",
    },
  ],
});
