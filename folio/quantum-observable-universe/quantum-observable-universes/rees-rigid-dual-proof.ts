import { proof } from "../../schema/builders";

export default proof({
  label: "prf:rees-rigid-dual",
  title: "Proof that the rigid dual of the Rees algebra specialises to the rigid duals of its fibres",
  uses: [
    "thm:rees-rigid-dual",
    "thm:dual-rigid-bimodule",
    "thm:rigid-dualizing-examples",
  ],
});
