import { proof } from "../../schema/builders";

export default proof({
  label: "prf:full-twist-twists",
  title: "Proof that the full twist acts by twists",
  lean: { ref: "qou:QOU.PreTranscription.T0FullTwist.full_twist_every_item" },
  uses: ["prop:full-twist-twists"],
});
