import { proof } from "../../schema/builders";

export default proof({
  label: "prf:transcription-closed-readout",
  title: "Proof that two transcriptions agree on closed diagrams",
  uses: ["cor:transcription-closed-readout", "prop:closed-diagram-observer-independence"],
});
