import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vdw-pskew-isolation",
  title: "Proof of the bar-even and bar-odd split of the Hopf weighting",
  uses: ["prop:vdw-pskew-isolation", "prop:hopf-link-symmetric-decomposition"],
});
