import { proof } from "../../schema/builders";

export default proof({
  label: "prf:oq-su2-haar-positive",
  title: "Proof of positivity of the Haar functional by weight blocks and Pick-kernel sums of squares",
  uses: ["prop:oq-su2-haar-positive", "prop:oq-su2-haar-functional"],
});
