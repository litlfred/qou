import { remark } from "../../schema/builders";

export default remark({
  label: "rem:quantum-dilogarithm-volume-motivation",
  title: "Three volumes of a knot: hyperbolic, Hecke weight, and dilogarithm",
  interprets: "meqou-standard-model:def:quantum-dilogarithm-volume",
  uses: ["meqou-standard-model:def:quantum-dilogarithm-volume", "meqou-foundations:thm:markov-trace-generator-ordered-factorisation"],
});
