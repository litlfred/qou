import { remark } from "../../schema/builders";

export default remark({
  label: "rem:knot-holonomy-amphichiral-route-fails",
  title: "Amphichirality does not make a knot holonomy self-conjugate",
  interprets: "prop:knot-holonomy-self-dual-routes",
  tags: ["eightfold-way", "holonomy", "amphichiral", "figure-eight"],
  uses: ["prop:knot-holonomy-self-dual-routes"],
  cites: ["riley1972"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Added under owner standing rule 2026-12-11 case 4 when the amphichiral route was dropped from prop:knot-holonomy-self-dual-routes after the 2026-12-26 round-2 review. The superseded route is kept in that block's authorNotes. Classical content; the trace computation is a 2x2 matrix product." },
  ],
});
