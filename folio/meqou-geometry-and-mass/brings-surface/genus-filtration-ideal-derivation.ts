import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:genus-filtration-ideal",
  label: "rem:genus-filtration-ideal-derivation",
  title: "Derivation: counting torus knots, Chebyshev degree, and the obstruction ideal",
  tags: [
    "torus-knot",
    "ideal",
    "chebyshev",
    "yekutieli",
    "obstruction",
    "genus",
    "hecke-algebra",
    "completeness",
  ],
  uses: ["prop:genus-filtration-ideal", "lem:hecke-genus-curvature", "rem:torus-evaluation-block-rank"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Part 0 claimed rank 5 at $g = 4$ and derived the genus from it; `rem:torus-evaluation-block-rank` shows that the rank is 4. Part III equated an obstruction class with the leading monomial; it now lists the discarded coefficients (`lem:hecke-genus-curvature`)." },
  ],
  cites: ["yekutieli2010"],
});
