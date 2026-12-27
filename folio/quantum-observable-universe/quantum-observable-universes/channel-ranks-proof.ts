import { proof } from "../../schema/builders";

export default proof({
  label: "prf:channel-ranks",
  title: "Proof of the channel ranks of the crossing",
  uses: ["thm:channel-ranks", "thm:crossing-from-loop-value", "prop:transcription-fibre-rank-two"],
});
