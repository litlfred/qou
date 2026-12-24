import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-theorem",
  of: "prop:markov-theorem",
  title: "Proof that closed braids are isotopic exactly when the braids are Markov equivalent",
  uses: ["prop:markov-theorem", "prop:alexander-theorem", "def:polygonal-link-type"],
  cites: ["markov1936", "birman1974"],
  lean: { ref: "qou:QOU.MathlibExt.PL.GeomBraid.markovTheorem_linkTypes", validation: "leanok" },
});
