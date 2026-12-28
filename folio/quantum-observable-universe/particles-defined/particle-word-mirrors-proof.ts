import { proof } from "../../schema/builders";

export default proof({
  label: "prf:particle-word-mirrors",
  title: "Proof of which words are conjugate to their mirrors",
  of: "prop:particle-word-mirrors",
  uses: ["prop:particle-word-mirrors"],
  lean: { ref: "qou:QOU.StandardModel.Particles.SectorTwists.particle_mirrors" },
});
