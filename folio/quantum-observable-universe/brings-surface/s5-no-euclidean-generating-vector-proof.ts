import { proof } from "../../schema/builders";

export default proof({
  label: "prf:s5-no-euclidean-generating-vector",
  title: "Proof that S5 has no generating vector of Euclidean signature",
  uses: ["lem:s5-no-euclidean-generating-vector"],
});
