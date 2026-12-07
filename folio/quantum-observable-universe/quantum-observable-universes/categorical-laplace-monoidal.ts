import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-laplace-monoidal",
  title: "Monoidality of the categorical Laplace transform",
  uses: ["def:categorical-laplace", "prop:categorical-laplace-exists", "prop:q-exponential-exists", "def:frobenius-pairing"],
  tags: ["laplace", "monoidal-functor", "conditional"],
});
