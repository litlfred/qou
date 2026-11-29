import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:plk-path-of-simple-polygons",
  title: "A path of simple polygons is a \u0394-equivalence",
  lean: { ref: "qou:BraidKnotOctonion.Topology.PL.Unknot.single_deltaEquiv_of_path" },
  uses: ["def:plk-polygonal-link"],
  cites: ["lickorish1997"],
  tags: ["pl-topology", "isotopy"],
});
