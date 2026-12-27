import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-fourier-unique",
  title: "Uniqueness of the categorical Fourier transform",
  uses: [
    "conj:categorical-fourier-exists",
    "conj:categorical-laplace-unique",
    "prop:categorical-laplace-dual",
  ],
  tracking: ["qou-wmcj"],
  tags: ["uniqueness", "fourier", "conditional"],
});
