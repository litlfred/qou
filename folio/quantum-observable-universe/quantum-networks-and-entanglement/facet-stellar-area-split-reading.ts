import { remark } from "../../schema/builders";

export default remark({
  label: "rem:facet-stellar-area-split-reading",
  interprets: "prop:facet-stellar-area-split",
  title: "Reading: recursive facet subdivision with energy shared by area",
  uses: ["prop:facet-stellar-area-split", "prop:high-energy-impact-folding-rebound", "prop:kron-tower-resistance"],
  tags: ["electrical-network", "refinement", "reading"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Provenance relocated from the block prose by the voice-leak drain (qou-d4kh, 2026-12-07); see docs/coordination/owner-rulings.md for each ruling: (owner ruling 2026-12-04); (owner ruling 2026-12-03)" },
  ],
});
