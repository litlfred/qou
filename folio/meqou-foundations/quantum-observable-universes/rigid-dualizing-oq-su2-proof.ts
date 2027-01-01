import { proof } from "../../schema/builders";

export default proof({
  label: "prf:rigid-dualizing-oq-su2",
  title: "Proof that $\\mathcal{O}_q(\\mathrm{SU}(2))$ has a rigid dualizing complex in degree $-3$",
  uses: [
    "thm:rigid-dualizing-oq-su2",
    "def:quantum-gauge-group",
  ],
});
