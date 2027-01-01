import { proof } from "../../schema/builders";

export default proof({
  label: "prf:graded-markov-trace-from-gs-filtration",
  title: "Proof of Graded Markov trace as the induced trace on $J^\\ell / J^{\\ell+1}$",
  uses: ["prop:graded-markov-trace-from-gs-filtration"],
  citedSteps: [{ cite: "geckpfeiffer2000" }, { cite: "mathas1999" }],
});
