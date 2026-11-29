import { definition } from "../../schema/builders";

export default definition({
  label: "def:plk-geometric-braid-closure",
  title: "The geometric closure of a braid word",
  defines: ["geometric-braid-closure", "strand-permutation"],
  lean: { ref: "qou:BraidKnotOctonion.Topology.PL.BraidClosure.GeomBraid.closureLink" },
  uses: ["prop:plk-link-of-piece-injective"],
  cites: ["alexander1923", "birman1974"],
  tags: ["pl-topology", "braid-closure"],
});
