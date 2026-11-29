import { definition } from "../../schema/builders";

export default definition({
  label: "def:plk-piece-injective",
  title: "Edge parametrisation and injective pieces",
  defines: ["edge-parametrisation", "piece-injective"],
  lean: { ref: "qou:BraidKnotOctonion.Topology.PL.PieceInjective.Polygon.PieceInjective" },
  uses: ["def:plk-polygon"],
  tags: ["pl-topology", "polygon"],
});
