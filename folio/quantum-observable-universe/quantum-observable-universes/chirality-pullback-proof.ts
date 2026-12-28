import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chirality-pullback",
  title: "Proof: Chirality descent pulled back to the quantum universe",
  lean: { ref: "qou:QOU.PreTranscription.T2CausalChiralitySheaf.VacuumPresheaf.chirality_pullback" },
  uses: ["prop:chirality-pullback"],
});
