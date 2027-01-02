import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pair-transcription",
  title: "Proof of the transcription of a pair",
  uses: ["prop:pair-transcription", "prop:pair-carries-product"],
});
