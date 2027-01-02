import { prose } from "../../schema/builders";

export default prose({
  label: "prose:chapter-overview",
  uses: [
    "def:categorical-time",
    "meqou-empirics:prop:em-coupling-fixed-point",
    "meqou-empirics:conj:alpha-em-two-loop-bloch-schwinger",
  ],
  cites: [
    "codata2022",
  ],
});
