import { definition } from "../../schema/builders";

export default definition({
  label: "def:plk-cobound-annulus",
  title: "Polygons cobounding an annulus",
  defines: ["cobound-an-annulus"],
  lean: { ref: "qou:BraidKnotOctonion.Topology.PL.TwistedBand.GeomBraid.CoboundAnnulus" },
  uses: ["def:plk-standard-annulus", "def:plk-polygon"],
  tags: ["pl-topology", "surface", "annulus"],
});
