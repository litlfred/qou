import { proof } from "../../schema/builders";

export default proof({
  label: "prf:exact-two-loop-qcd-upward-compression",
  title:
    "Proof of the two-loop colour beta cascade, exact inverse-coupling potential, and upward asymptotic-freedom compression",
  uses: ["prop:exact-two-loop-qcd-upward-compression"],
  citedSteps: [{ cite: "chetyrkin-kniehl-steinhauser1997" }],
});
