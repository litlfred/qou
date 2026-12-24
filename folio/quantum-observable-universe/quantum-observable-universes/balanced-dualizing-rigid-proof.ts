import { proof } from "../../schema/builders";

export default proof({
  label: "prf:balanced-dualizing-rigid",
  title: "Proof that a balanced dualizing complex is rigid",
  uses: [
    "thm:balanced-dualizing-rigid",
    "def:graded-dualizing-complexes",
  ],
});
