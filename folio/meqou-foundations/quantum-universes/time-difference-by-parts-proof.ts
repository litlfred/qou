import { proof } from "../../schema/builders";

export default proof({
  label: "prf:time-difference-by-parts",
  title: "Proof of integration by parts for the time difference",
  uses: ["prop:time-difference-by-parts", "def:time-difference", "prop:time-difference-calculus"],
});
