import { remark } from "../../schema/builders";

export default remark({
  label: "rem:neutron-qvalue-comparison",
  title: "Numerical evaluation of the symbolic neutron $Q$-value",
  interprets: "prop:neutron-qvalue-symbolic",
  uses: [
    "prop:neutron-qvalue-symbolic",
    "def:sector-labelled-mass",
    "prop:q-beta-cos-resummation",
    "rem:energy-scale-planck",
  ],
  tags: [
    "beta-decay",
    "q-value",
    "neutron",
    "comparison",
  ],
  computation: {
    engine: "python",
    script: "computations/codata_masses.py",
    witness: "computations/codata-masses.witness.json",
    status: "verified",
  },
});
