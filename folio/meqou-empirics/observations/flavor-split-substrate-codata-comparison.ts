import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:ident:flavor-split-aether-mass",
  label: "rem:flavor-split-aether-codata-comparison",
  renamedFrom: ["rem:flavor-split-substrate-codata-comparison"],
  title: "Comparison of the flavor-split formula with CODATA",
  tags: ["flavor-split", "codata-comparison", "comparison-boundary", "precision"],
  uses: ["meqou-standard-model:prop:flavor-split-aether", "meqou-standard-model:ident:flavor-split-aether-mass"],
  computation: {
    engine: "python",
    script: "computations/probes/flavor_split_substrate_probe.py",
    witness: "computations/probes/flavor-split-substrate-probe.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
});
