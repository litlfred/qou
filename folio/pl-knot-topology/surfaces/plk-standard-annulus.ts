import { definition } from "../../schema/builders";

export default definition({
  label: "def:plk-standard-annulus",
  title: "The standard triangulated annulus",
  defines: ["standard-annulus"],
  lean: { ref: "qou:BraidKnotOctonion.Topology.PL.Annulus.annulus" },
  uses: ["def:plk-triangle-complex"],
  tags: ["pl-topology", "surface", "annulus"],
});
