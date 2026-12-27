import { proof } from "../../schema/builders";

export default proof({
  label: "prf:closed-shell-mean-index",
  of: "prop:closed-shell-mean-index",
  title: "Proof: The mean shell index of filled oscillator shells",
  uses: ["prop:closed-shell-mean-index"],
  lean: { ref: "qou:QOU.Nuclear.ClosedShellOscillatorIdentity.ratio_bounds" },
});
