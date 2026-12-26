import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-trace-z-degree-bound",
  of: "prop:markov-trace-z-degree-bound",
  title: "Proof of any Markov trace on a Hecke-type braid tower has z-degree at most the word length minus the strand number plus one, with equality on positive words",
  lean: { ref: "qou:QOU.StandardModel.MFWBraidedTraceDegree.positive_word_sharp" },
  uses: ["prop:markov-trace-z-degree-bound"],
});
