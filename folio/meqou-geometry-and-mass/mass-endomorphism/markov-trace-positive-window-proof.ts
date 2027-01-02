import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-trace-positive-window",
  of: "prop:markov-trace-positive-window",
  title: "Proof: When the Markov trace of the Hecke algebra is positive",
  uses: ["prop:markov-trace-positive-window", "meqou-foundations:prop:wenzl-markov-trace-weights", "prop:markov-trace-gram-determinant", "meqou-foundations:prop:hoefsmit-seminormal-form", "prop:markov-gram-star-positive"],
  lean: { ref: "qou:QOU.SchurWeyl.PositiveWindow.forall_pos_iff" },
});
