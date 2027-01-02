import { proof } from "../../schema/builders";

export default proof({
  label: "prf:collision-fusion-bond-gaps",
  of: "prop:collision-fusion-bond-gaps",
  title: "Proof of compound formation thresholds, mirror branching equality, and stability gaps",
  uses: [
    "prop:collision-fusion-bond-gaps",
    "def:collision-transition",
    "prop:collision-gap-threshold",
  ],
  lean: { ref: "qou:QOU.Confinement.collision_fusion_bond_gaps" },
});
