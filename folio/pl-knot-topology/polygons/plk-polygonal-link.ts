import { definition } from "../../schema/builders";

export default definition({
  label: "def:plk-polygonal-link",
  title: "Polygonal links and \u0394-equivalence",
  defines: ["polygonal-link", "delta-move", "delta-equivalence", "link-type"],
  lean: { ref: "qou:BraidKnotOctonion.PLPolygonalLink.DeltaEquiv" },
  uses: ["def:plk-polygon"],
  cites: ["lickorish1997", "rolfsen"],
  tags: ["pl-topology", "polygonal-link", "delta-move"],
});
