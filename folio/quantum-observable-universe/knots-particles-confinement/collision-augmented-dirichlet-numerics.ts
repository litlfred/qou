import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): provenance wording; original: \"a certified 60-digit computation at the proton pin, not from a proof.\"" },
  ],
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
