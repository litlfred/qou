import { prose } from "../../schema/builders";

export default prose({
  label: "prose:chapter-overview",
  uses: [
    "def:categorical-time",
    "prop:em-coupling-fixed-point",
    "conj:alpha-em-two-loop-bloch-schwinger",
  ],
  cites: [
    "codata2022",
  ],
});
