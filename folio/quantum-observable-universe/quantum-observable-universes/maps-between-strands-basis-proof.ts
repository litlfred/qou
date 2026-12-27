import { proof } from "../../schema/builders";

export default proof({
  label: "prf:maps-between-strands-basis",
  title: "Proof that the noncrossing diagrams are a basis of the maps between strands",
  uses: [
    "thm:maps-between-strands-basis",
    "thm:crossing-from-loop-value",
    "thm:strands-are-planar",
    "prop:transcription-fibre-rank-two",
    "prop:temperley-lieb-comodule-maps",
  ],
});
