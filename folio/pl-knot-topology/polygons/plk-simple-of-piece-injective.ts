import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:plk-simple-of-piece-injective",
  title: "A piece-injective polygon is simple",
  lean: { ref: "qou:BraidKnotOctonion.Topology.PL.PieceInjective.Polygon.isSimple_of_pieceInjective" },
  uses: ["def:plk-piece-injective"],
  tags: ["pl-topology", "polygon"],
});
