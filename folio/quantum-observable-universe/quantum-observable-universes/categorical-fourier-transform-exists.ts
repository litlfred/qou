import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-fourier-exists",
  title: "Existence of the categorical Fourier transform",
  uses: [
    "def:categorical-fourier",
    "prop:categorical-laplace-exists",
    "prop:categorical-coordinate-ring",
    "conj:categorical-laplace-monoidal",
  ],
  tracking: ["qou-kdos"],
  tags: ["existence", "fourier", "peter-weyl", "conditional"],
});
