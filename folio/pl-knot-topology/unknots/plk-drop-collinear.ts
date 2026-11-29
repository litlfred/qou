import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:plk-drop-collinear",
  title: "Removing a collinear vertex",
  lean: { ref: "qou:BraidKnotOctonion.Topology.PL.Unknot.PolygonalLink.deltaEquiv_single_dropCollinear" },
  uses: ["def:plk-polygonal-link"],
  cites: ["lickorish1997"],
  tags: ["pl-topology", "delta-move"],
});
