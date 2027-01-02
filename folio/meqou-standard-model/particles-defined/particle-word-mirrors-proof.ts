import { proof } from "../../schema/builders";

export default proof({
  label: "prf:particle-word-mirrors",
  title: "Writhe as a conjugacy invariant, and the conjugator of the vertex",
  of: "prop:particle-word-mirrors",
  uses: ["prop:particle-word-mirrors"],
  lean: { ref: "qou:QOU.StandardModel.Particles.SectorTwists.particle_mirrors" },
});
