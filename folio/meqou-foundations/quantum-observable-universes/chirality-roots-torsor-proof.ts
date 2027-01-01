import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chirality-roots-torsor",
  title: "Proof: Chirality roots as a torsor",
  lean: { ref: "qou:QOU.PreTranscription.T2CausalChiralitySheaf.VacuumPresheaf.roots_torsor" },
  uses: ["prop:chirality-roots-torsor"],
});
