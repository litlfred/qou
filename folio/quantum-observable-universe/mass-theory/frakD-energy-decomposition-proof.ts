import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frakD-energy-decomposition",
  of: "prop:frakD-energy-decomposition",
  title: "Proof of the bar-parity energy decomposition",
  uses: ["prop:frakD-energy-decomposition", "def:bar-involution"],
  lean: { ref: "qou:QOU.MassTheory.FrakD.bar_parity_decomposition" },
});
