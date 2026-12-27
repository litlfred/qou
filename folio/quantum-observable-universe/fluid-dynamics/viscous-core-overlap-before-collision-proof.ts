import { proof } from "../../schema/builders";

export default proof({
  label: "prf:viscous-core-overlap-before-collision",
  of: "prop:viscous-core-overlap-before-collision",
  title: "Proof: Viscous growth alone makes the cores of a pair overlap before they collide",
  uses: ["prop:viscous-core-overlap-before-collision"],
  lean: { ref: "qou:QOU.FluidDynamics.PairViscousRace.viscous_race_won" },
});
