import { remark } from "../../schema/builders";

export default remark({
  label: "rem:facet-stellar-area-split-reading",
  interprets: "prop:facet-stellar-area-split",
  title: "Reading: recursive facet subdivision with energy shared by area",
  uses: ["prop:facet-stellar-area-split", "prop:high-energy-impact-folding-rebound", "prop:kron-tower-resistance"],
  tags: ["electrical-network", "refinement", "reading"],
});
