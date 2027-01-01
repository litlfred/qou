import { definition } from "../../schema/builders";

export default definition({
  label: "def:collision-transition",
  defines: ["collision-transition", "collision-gap", "metastable-confined-state"],
  title: "Collision transition and collision gap",
  lean: { ref: "qou:QOU.Optimization.CollisionBarrier.Allowed",
    validation: "not_checked",
  },
  uses: [
    // Confinement of the endpoints is the per-block Frobenius positivity of this definition.
    "def:confined-particle",
  ],
  tags: ["confinement", "collision", "energy-landscape", "tunnelling"],
});
