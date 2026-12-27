import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ch4-lp-dual-binding",
  title: "Proof that no strand ordering of $CH_4$ is symmetric in the hydrogens",
  uses: ["prop:ch4-lp-dual-binding", "def:ch4-molecular-braid"],
});
