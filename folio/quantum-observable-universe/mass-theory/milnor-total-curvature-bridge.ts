import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:milnor-total-curvature-bridge",
  title: "Milnor's theorem: the least total curvature in an isotopy class is $2\\pi$ times the bridge number",
  tracking: ["qou-63xn"],
  provedIn: { cite: "milnor1950", locator: "§3–§4, Thm. 3.3 and Cor." },
  cites: ["milnor1950"],
  tags: ["total-curvature", "bridge-number", "fary-milnor", "classical", "knot-theory"],
  authorNotes: [
    { kind: "status", date: "2026-12-20", body: "First step formalised, not the statement: `QOU.Transcendental.Knot.FenchelPolygon.two_pi_le_polygonCurv` proves Fenchel's bound for closed polygons in any real inner product space (total curvature, the sum of the turning angles, is at least $2\\pi$). That is the lower bound $\\kappa \\ge 2\\pi$ for a single closed polygonal curve, which is Milnor's bound when $b(L) = 1$; links (curvature summed over several components) are not covered. The bound $2\\pi\\, b(L)$ for $b(L) \\ge 2$ (Crofton formula), the passage from polygons to smooth curves and the upper bound stay cited (Milnor 1950)." },
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: needs braid-closure and Markov-move types (F14) together with total curvature of space curves and the bridge number. Tracked in bean x4wf." },
  ],
});
