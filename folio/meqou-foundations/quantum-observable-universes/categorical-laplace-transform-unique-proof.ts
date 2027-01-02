import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-laplace-unique",
  of: "prop:categorical-laplace-unique",
  title: "Proof of uniqueness of the Laplace transform",
  uses: ["prop:categorical-laplace-unique", "prop:categorical-laplace-dual"],
});
