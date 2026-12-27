import { proof } from "../../schema/builders";

export default proof({
  label: "prf:flip-amplitude-and-part",
  of: "prop:flip-amplitude-and-part",
  title: "Proof of what the target flip takes from both controls",
  uses: ["prop:flip-amplitude-and-part", "prop:toffoli-transfer-matrix"],
  lean: { ref: "qou:QOU.InformationTheory.FlipAndPart.flip_amplitude_and_part" },
});
