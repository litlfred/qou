import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-laplace-unique",
  title: "Uniqueness of the categorical Laplace transform",
  uses: [
    "prop:categorical-laplace-exists",
    "prop:q-exponential-unique",
    "conj:categorical-laplace-monoidal",
    "def:frobenius-pairing",
  ],
  tracking: ["qou-gm4q"],
  tags: ["uniqueness", "laplace", "conditional"],
});
