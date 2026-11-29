import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:plk-twisted-band-embedded",
  title: "The twisted band is embedded",
  lean: { ref: "qou:BraidKnotOctonion.Topology.PL.TwistedBand.GeomBraid.bandMap_embedded" },
  uses: ["def:plk-twisted-band", "prop:plk-embedded-of-meets-properly", "prop:plk-separating-function"],
  tags: ["pl-topology", "surface", "braid-closure"],
});
