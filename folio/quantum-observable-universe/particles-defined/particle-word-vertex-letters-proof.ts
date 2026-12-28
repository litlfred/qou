import { proof } from "../../schema/builders";

export default proof({
  label: "prf:particle-word-vertex-letters",
  title: "Proof of the count of vertex letters",
  of: "prop:particle-word-vertex-letters",
  uses: ["prop:particle-word-vertex-letters"],
  lean: { ref: "qou:QOU.StandardModel.Particles.SectorTwists.particle_letters" },
});
