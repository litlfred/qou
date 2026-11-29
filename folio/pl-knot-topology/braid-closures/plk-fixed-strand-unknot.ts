import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:plk-fixed-strand-unknot",
  title: "A fixed strand closes to an unknot",
  lean: { ref: "qou:BraidKnotOctonion.Topology.PL.BraidClosureUnknot.GeomBraid.closureLink_comp_deltaEquiv_unknot" },
  uses: ["prop:plk-closure-components", "prop:plk-rectangle-unknot", "prop:plk-drop-collinear", "prop:plk-path-of-simple-polygons"],
  cites: ["birman1974", "rolfsen"],
  tags: ["pl-topology", "braid-closure", "unknot"],
});
