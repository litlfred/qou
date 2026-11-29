import { definition } from "../../schema/builders";

export default definition({
  label: "def:plk-twisted-band",
  title: "The twisted band of a pure two-strand braid",
  defines: ["twisted-band"],
  lean: { ref: "qou:BraidKnotOctonion.Topology.PL.TwistedBand.GeomBraid.bandMap" },
  uses: ["def:plk-standard-annulus", "def:plk-geometric-braid-closure"],
  tags: ["pl-topology", "surface", "braid-closure"],
});
