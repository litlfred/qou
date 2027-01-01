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
  interprets: "meqou-geometry-and-mass:thm:dp-exponential-and-logarithm",
  uses: [
    "meqou-geometry-and-mass:thm:dp-exponential-and-logarithm",
    "meqou-empirics:rem:epistemic-status-of-calibrations",
  ],
  cites: ["berthelot1974"],
});
