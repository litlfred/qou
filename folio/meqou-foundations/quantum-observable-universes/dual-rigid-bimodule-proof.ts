import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dual-rigid-bimodule",
  title: "Proof that the dual is the rigid dualizing bimodule",
  uses: [
    "thm:dual-rigid-bimodule",
    "thm:aether-self-duality",
  ],
});
