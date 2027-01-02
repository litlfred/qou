import { proof } from "../../schema/builders";

export default proof({
  label: "prf:universe-with-given-loop-value",
  title: "Proof that every unit gives a quantum observable universe with its loop value",
  lean: { ref: "qou:QOU.QuantumObservableUniverses.universe_with_given_loop_value_full" },
  uses: [
    "thm:universe-with-given-loop-value",
    "prop:temperley-lieb-comodule-maps",
    "prop:transcription-fibre-rank-two",
    "prop:weight-model",
    "prop:component-vacuum-sheaf",
  ],
});
