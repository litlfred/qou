import { proof } from "../../schema/builders";

export default proof({
  label: "prf:universe-with-given-loop-value",
  title: "Proof that every unit gives a quantum observable universe with its loop value",
  lean: { ref: "qou:QOU.QuantumObservableUniverses.universe_with_given_loop_value_items" },
  uses: [
    "thm:universe-with-given-loop-value",
    "prop:temperley-lieb-comodule-maps",
    "prop:transcription-fibre-rank-two",
    "prop:quantum-observable-universe-exists",
  ],
});
