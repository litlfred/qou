import { proof } from "../../schema/builders";

export default proof({
  label: "prf:rees-dualizing-complex",
  title: "Proof that the dualizing complex of the Rees algebra gives that of the filtered algebra",
  uses: [
    "thm:rees-dualizing-complex",
    "def:graded-dualizing-complexes",
    "thm:balanced-dualizing-rigid",
  ],
});
