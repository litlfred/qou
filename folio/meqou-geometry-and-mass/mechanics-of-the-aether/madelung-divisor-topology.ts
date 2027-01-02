import { remark } from "../../schema/builders";

export default remark({
  interprets: "rem:madelung-fluid",
  label: "rem:madelung-divisor-topology",
  title: "Divisor topology of the wavefunction zero-locus",
  uses: ["rem:madelung-fluid", "prop:mass-not-holonomy-plus-dilogarithm"],
  tags: ["divisor", "vortex", "blowup", "linking"],
});
