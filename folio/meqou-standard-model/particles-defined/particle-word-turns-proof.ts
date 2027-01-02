import { proof } from "../../schema/builders";

export default proof({
  label: "prf:particle-word-turns",
  title: "Counting crossings, and the square of the electron word",
  of: "prop:particle-word-turns",
  uses: ["prop:particle-word-turns"],
  lean: { ref: "qou:QOU.StandardModel.Particles.SectorTwists.particle_turns" },
});
