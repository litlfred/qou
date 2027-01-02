import { proof } from "../../schema/builders";

export default proof({
  label: "prf:particle-word-vertex-letters",
  title: "Traces of products of blocks",
  of: "prop:particle-word-vertex-letters",
  uses: ["prop:particle-word-vertex-letters", "prop:particle-word-duals"],
  lean: { ref: "qou:QOU.StandardModel.Particles.SectorTwists.particle_letters" },
});
