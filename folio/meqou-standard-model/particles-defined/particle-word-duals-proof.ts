import { proof } from "../../schema/builders";

export default proof({
  label: "prf:particle-word-duals",
  title: "Undoing the half turn by conjugation",
  of: "prop:particle-word-duals",
  uses: ["prop:particle-word-duals"],
  lean: { ref: "qou:QOU.StandardModel.Particles.SectorTwists.particle_duals" },
});
