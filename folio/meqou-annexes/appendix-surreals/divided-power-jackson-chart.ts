import { remark } from "../../schema/builders";

export default remark({
  label: "rem:divided-power-jackson-chart",
  title:
    "The Jackson chart is the integral one: the $\\hat{A}^2$ factor as a " +
    "Bernoulli tail in divided powers",
  tags: [
    "surreals",
    "divided-powers",
    "constructivist",
    "jackson-chart",
    "a-hat",
    "polylogarithm",
    "figure-eight-knot",
  ],
  interprets: "thm:divided-power-exp-log",
  uses: [
    "thm:divided-power-exp-log",
    "meqou-empirics:rem:epistemic-status-of-calibrations",
  ],
  cites: ["berthelot1974"],
});
