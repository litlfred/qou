import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-laplace-unique",
  title: "Uniqueness of the categorical Laplace transform",
  uses: [
    "prop:categorical-laplace-exists",
    "prop:q-exponential-unique",
    "prop:categorical-laplace-dual",
    "prop:categorical-laplace-obstruction",
  ],
  tracking: ["qou-gm4q"],
  tags: ["uniqueness", "laplace", "conditional"],
});
