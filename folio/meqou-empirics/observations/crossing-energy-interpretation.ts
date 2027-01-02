import { remark } from "../../schema/builders";

export default remark({
  label: "rem:crossing-energy-interpretation",
  title: "Physical interpretation: strong binding and Coulomb repulsion",
  interprets: "meqou-standard-model:prop:crossing-energy-decomposition",
  uses: [
    "meqou-standard-model:prop:crossing-energy-decomposition",
    "rem:mass-comparison-table",
    "meqou-standard-model:rem:borromean-topological-confinement",
  ],
  tags: [
    "crossing-energy", "strong-force", "coulomb",
    "pair-creation", "electromagnetism", "interpretation",
  ],
});
