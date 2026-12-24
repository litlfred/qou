import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tetrahedral-hbond-directions",
  title: "Proof of The four H-bond directions are tetrahedral ($\\cos\\theta_0 = -1/3$)",
  uses: ["prop:tetrahedral-hbond-directions", "def:h2o-molecular-braid"],
});
