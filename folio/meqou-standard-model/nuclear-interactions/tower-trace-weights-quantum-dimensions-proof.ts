import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tower-trace-weights-quantum-dimensions",
  of: "prop:tower-trace-weights-quantum-dimensions",
  title: "Proof: The weights of a scaling tower trace are quantum dimensions",
  uses: ["prop:tower-trace-weights-quantum-dimensions"],
  lean: { ref: "qou:QOU.Nuclear.SpectralDualityTransfer.tower_trace_weights_every_item" },
});
