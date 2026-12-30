import { proof } from "../../schema/builders";

export default proof({
  label: "prf:time-difference-calculus",
  title: "Proof of the Leibniz rule for the time difference",
  uses: ["prop:time-difference-calculus", "def:time-difference", "prop:categorical-time-calculus"],
});
