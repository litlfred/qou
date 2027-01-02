import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-traces-solid-torus",
  of: "prop:markov-traces-solid-torus",
  title: "Proof: All Markov traces for braids in a solid torus",
  uses: ["prop:markov-traces-solid-torus"],
  lean: { ref: "qou:TypeBMarkov.geck_lambropoulou_theorem_4_3" },
});
