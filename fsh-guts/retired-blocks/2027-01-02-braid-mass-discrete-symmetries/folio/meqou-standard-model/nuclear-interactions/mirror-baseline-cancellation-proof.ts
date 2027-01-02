import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mirror-baseline-cancellation",
  title: "Proof of the mirror-pair cancellation of the bar-even baseline",
  uses: ["prop:mirror-baseline-cancellation", "def:atomic-braid"],
});
