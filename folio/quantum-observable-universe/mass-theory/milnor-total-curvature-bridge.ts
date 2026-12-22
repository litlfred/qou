import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:milnor-total-curvature-bridge",
  title: "Milnor's theorem: the least total curvature in an isotopy class is $2\\pi$ times the bridge number",
  tracking: ["qou-63xn"],
  provedIn: { cite: "milnor1950", locator: "§3–§4, Thm. 3.3 and Cor." },
  cites: ["milnor1950"],
  tags: ["total-curvature", "bridge-number", "fary-milnor", "classical", "knot-theory"],
  authorNotes: [
    { kind: "status", date: "2026-12-20", body: "Lower bound formalised for closed polygons, not the statement: `QOU.Transcendental.Knot.MilnorCrofton.two_pi_mul_le_totalCurv` proves $\\kappa(P) \\ge 2\\pi\\,\\mu(P)$ for every closed polygon $P$ with distinct consecutive vertices in a finite-dimensional real inner product space, where $\\kappa(P)$ is the sum of the turning angles and $\\mu(P)$ is any lower bound for the number of local maxima of a generic height function (the crookedness is the largest). The proof is Crofton's formula by measure (a lune of angle $\\theta$ fills $\\theta/2\\pi$ of the ball). The case $\\mu \\ge 1$ recovers Fenchel's bound (`two_pi_le_totalCurv`; also `FenchelPolygon.two_pi_le_polygonCurv`). Still cited (Milnor 1950): $\\mu(P) \\ge b(L)$ for a representative $P$ of $L$, the passage from polygons to smooth curves, links with several components, and the upper bound." },
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: needs braid-closure and Markov-move types (F14) together with total curvature of space curves and the bridge number. Tracked in bean x4wf." },
  ],
});
