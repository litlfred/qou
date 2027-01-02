import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-integer-square-bounds",
  title: "Proof of the two-sided bounds on the square of a $q$-integer",
  uses: ["prop:q-integer-square-bounds"],
});
