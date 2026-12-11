import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-chart-transition-semidirect",
  title: "The chart-transition group of $\\mathbb{P}_q(V)$ is a semidirect product",
  uses: ["prop:categorical-coordinate-ring", "rem:affine-chart-origin-of-i-and-q", "rem:braiding-unit-circle-convention", "rem:i-as-braiding-orientation"],
  tracking: ["qou-pbgp"],
  tags: ["categorical-coordinate", "chart-transition", "projective-line", "semidirect-product"],
});
