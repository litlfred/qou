import { remark } from "../../schema/builders";

export default remark({
  label: "rem:collision-augmented-dirichlet-numerics",
  title: "The augmented height on the two- and three-particle chains",
  interprets: "prop:collision-augmented-dirichlet-separation",
  uses: [
    "prop:collision-augmented-dirichlet-separation",
    "rem:collision-lagrangian-height",
    "def:confined-particle",
  ],
  computation: {
    engine: "python+mpmath",
    script: "computations/probes/electrical_collision_network_probe.py",
    witness: [
      "computations/probes/electrical-collision-network-probe.witness.json",
    ],
    status: "verified",
  },
  tags: ["confinement", "collision", "lp-dual", "augmented-lagrangian", "computation"],
});
