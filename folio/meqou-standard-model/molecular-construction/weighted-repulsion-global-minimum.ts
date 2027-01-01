import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weighted-repulsion-global-minimum",
  title: "The symmetric domain geometries are global minima",
  lean: {
    ref: "qou:QOU.Molecular.pairEnergy_global_min",
    validation: "not_checked",
  },
  computation: {
    engine: "python",
    status: "verified",
    script: "computations/molecular_angle_master_table.py",
    witness: ["computations/molecular-angle-master-table.witness.json"],
  },
  uses: ["prop:symmetric-block-domain-weight", "rem:domain-weight-vsepr-angles"],
  tags: [
    "VSEPR",
    "bond-angle",
    "global-minimum",
    "convexity",
    "Gram-matrix",
    "molecular-geometry",
  ],
});
