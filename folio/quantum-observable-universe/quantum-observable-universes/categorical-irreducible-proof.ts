import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-irreducible",
  title: "Proof of irreducibility from observability",
  uses: ["lem:categorical-irreducible"],
});
