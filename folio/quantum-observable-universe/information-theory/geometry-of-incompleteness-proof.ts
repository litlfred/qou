import { proof } from "../../schema/builders";

export default proof({
  label: "prf:geometry-of-incompleteness",
  title: "Proof that a Turing-complete QOU has a nonempty horizon",
  uses: ["thm:geometry-of-incompleteness", "def:computational-boundary", "def:information-bandwidth"],
});
