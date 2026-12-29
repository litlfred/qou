import { proof } from "../../schema/builders";

export default proof({
  label: "prf:crossing-from-loop-value",
  title: "Proof that the loop value forces the crossing",
  uses: ["thm:crossing-from-loop-value", "thm:kauffman-crossing", "thm:kauffman-fusion", "prop:transcription-fibre-rank-two"],
});
