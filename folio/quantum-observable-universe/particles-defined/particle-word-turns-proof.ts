import { proof } from "../../schema/builders";

export default proof({
  label: "prf:particle-word-turns",
  title: "Proof of the turns of the particle words",
  of: "prop:particle-word-turns",
  uses: ["prop:particle-word-turns"],
  lean: { ref: "qou:QOU.StandardModel.Particles.SectorTwists.particle_turns" },
});
