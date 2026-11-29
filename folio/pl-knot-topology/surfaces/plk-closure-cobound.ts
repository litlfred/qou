import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:plk-closure-cobound",
  title: "The two components of a pure two-strand closure cobound an annulus",
  lean: { ref: "qou:BraidKnotOctonion.Topology.PL.TwistedBand.GeomBraid.closure_cobound" },
  uses: ["thm:plk-twisted-band-embedded", "def:plk-cobound-annulus", "prop:plk-closure-components"],
  tags: ["pl-topology", "surface", "braid-closure", "annulus"],
});
