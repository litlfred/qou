import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:energy-momentum-relation",
  title: "Energy--momentum relation on the causal cone",
  tags: ["mass-energy", "speed-of-light", "energy-momentum", "ring-level"],
  lean: {
    ref: "qou:QOU.Core.EnergyMomentumRelation.causal_cone_energy_momentum",
    validation: "not_checked",
  },
  proofs: ["prf:energy-momentum-relation"],
  uses: ["def:aether-parameter", "def:information-speed-of-light"],
  cites: ["landau1975"],
});
