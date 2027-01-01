import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:milnor-total-curvature-bridge",
  uses: ["meqou-geometry-and-mass:prop:milnor-total-curvature-bridge-number"],
  title: "Milnor's theorem: the least total curvature in an isotopy class is $2\\pi$ times the bridge number",
  tracking: ["qou-63xn"],
  lean: { ref: "qou:QOU.Transcendental.Knot.MilnorSmooth.milnor_bridge_three", validation: "leanok" },
  cites: ["milnor1950"],
  tags: ["total-curvature", "bridge-number", "fary-milnor", "classical", "knot-theory"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "`QOU.Transcendental.Knot.MilnorSmooth.milnor_bridge_three` proves the statement; `milnor_bridge` proves it in every finite-dimensional real inner product space. A tame link is a set ambient isotopic to a smooth link, the isotopy class is the topological ambient one, and the bridge number is the least number of maxima over representatives and directions with nondegenerate critical points. The lower bound uses the lune volume of `QOU.Transcendental.Knot.MilnorCrofton.luneVol_eq`." },
  ],
});
