import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weyl-centre-scalar",
  title: "Proof: inner derivations of a commutative algebra vanish; an element commuting with a generating set is central",
  uses: ["lem:weyl-centre-scalar"],
});
