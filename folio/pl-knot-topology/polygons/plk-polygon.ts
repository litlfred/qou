import { definition } from "../../schema/builders";

export default definition({
  label: "def:plk-polygon",
  title: "Polygons and simple polygons",
  defines: ["polygon", "simple-polygon"],
  lean: { ref: "qou:BraidKnotOctonion.PLPolygonalLink.Polygon.IsSimple" },
  uses: [],
  cites: ["rolfsen"],
  tags: ["pl-topology", "polygon"],
});
