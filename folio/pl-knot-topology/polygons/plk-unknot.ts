import { definition } from "../../schema/builders";

export default definition({
  label: "def:plk-unknot",
  title: "The unknot",
  defines: ["unknot"],
  lean: { ref: "qou:BraidKnotOctonion.PLPolygonalLink.unknot" },
  uses: ["def:plk-polygonal-link"],
  tags: ["pl-topology", "unknot"],
});
