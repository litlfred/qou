import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-fourier-peter-weyl",
  title: "Peter–Weyl description of the categorical Fourier transform",
  uses: ["def:categorical-fourier", "conj:categorical-fourier-exists", "def:quantum-observable-universe"],
  cites: ["woronowicz1987"],
  tags: ["fourier", "peter-weyl", "conditional"],
});
