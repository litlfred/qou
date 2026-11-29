import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:plk-link-of-piece-injective",
  title: "Jointly injective pieces give a polygonal link",
  lean: { ref: "qou:BraidKnotOctonion.Topology.PL.PieceInjective.PolygonalLink.ofPieceInjective" },
  uses: ["prop:plk-simple-of-piece-injective", "def:plk-polygonal-link"],
  tags: ["pl-topology", "polygonal-link"],
});
