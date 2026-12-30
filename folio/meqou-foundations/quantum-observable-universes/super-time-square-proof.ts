import { proof } from "../../schema/builders";

export default proof({
  label: "prf:super-time-square",
  title: "Proof that the square of super time is the Casimir plus one",
  uses: [
    "prop:super-time-square",
    "def:super-time",
  ],
});
