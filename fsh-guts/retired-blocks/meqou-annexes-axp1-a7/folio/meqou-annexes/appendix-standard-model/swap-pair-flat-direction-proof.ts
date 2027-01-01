import { proof } from "../../schema/builders";

export default proof({
  label: "prf:swap-pair-flat-direction",
  title: "Proof that a light doublet has no self-coupling",
  uses: ["prop:swap-pair-flat-direction"],
});
