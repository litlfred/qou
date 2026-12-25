import { proof } from "../../schema/builders";

export default proof({
  label: "prf:van-den-bergh-duality-oq-su2",
  title: "Proof of Van den Bergh duality for $\\mathcal{O}_q(\\mathrm{SU}(2))$",
  uses: [
    "thm:van-den-bergh-duality-oq-su2",
    "thm:rigid-dualizing-oq-su2",
  ],
});
