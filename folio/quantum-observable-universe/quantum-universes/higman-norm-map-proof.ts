import { proof } from "../../schema/builders";

export default proof({
  label: "prf:higman-norm-map",
  lean: { ref: "qou:QOU.QuantumObservableUniverse.Higman.higman_norm_map" },
  title: "Proof: the Higman norm map is central and kills commutators",
  uses: ["lem:higman-norm-map"],
});
