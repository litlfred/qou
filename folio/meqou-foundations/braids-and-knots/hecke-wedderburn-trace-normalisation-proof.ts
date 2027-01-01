import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-wedderburn-trace-normalisation",
  title: "Proof of prop:hecke-wedderburn-trace-normalisation",
  proves: "prop:hecke-wedderburn-trace-normalisation",
  uses: ["prop:hecke-wedderburn-trace-normalisation", "thm:jones-markov-trace", "prop:hecke-semisimple-criterion"],
  tags: ["wedderburn", "markov-trace", "plancherel", "normalisation", "hecke-algebra"],
});
