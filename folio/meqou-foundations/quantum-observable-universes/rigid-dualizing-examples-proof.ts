import { proof } from "../../schema/builders";

export default proof({
  label: "prf:rigid-dualizing-examples",
  title: "Proof that the two complexes are rigid dualizing complexes",
  uses: [
    "thm:rigid-dualizing-examples",
    "thm:rigid-dualizing-oq-su2",
    "thm:dual-rigid-bimodule",
  ],
});
