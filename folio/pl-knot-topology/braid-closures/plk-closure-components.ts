import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:plk-closure-components",
  title: "The geometric closure is a polygonal link with one component per cycle",
  lean: { ref: "qou:BraidKnotOctonion.Topology.PL.BraidClosure.GeomBraid.closureLink_k" },
  uses: ["def:plk-geometric-braid-closure"],
  tags: ["pl-topology", "braid-closure"],
});
