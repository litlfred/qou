import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:full-pole-structure-mass-trace",
  label: "rem:full-pole-structure-mass-trace-interpretation",
  title: "The Mittag-Leffler residue sum as a heuristic shadow of the Habiro expansion",
  uses: ["conj:full-pole-structure-mass-trace", "conj:gb-residue-spectral-sum"],
});
