import { remark } from "../../schema/builders";

export default remark({
  label: "rem:vertex-letters-hyperbolic",
  title: "Vertex letters and hyperbolic volume",
  interprets: "prop:particle-word-vertex-letters",
  uses: ["prop:particle-word-vertex-letters", "prop:lepton-connector-monodromy"],
  cites: ["gueritaud2006"],
  tags: ["hyperbolic-volume", "vertex", "muon", "tau"],
});
