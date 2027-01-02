import { remark } from "../../schema/builders";

export default remark({
  label: "rem:Q-value-transition-properties",
  interprets: "meqou-standard-model:def:Q-value-transition",
  title:
    "Crossing-level decomposition, the $q$-anomaly, and non-conservation of $\\mathcal{Q}_q$",
  tags: [
    "q-value",
    "transition-energy",
    "beta-decay",
    "crossing-change",
    "recoil",
    "kinetic-energy",
    "skein",
    "q-anomaly",
  ],
  uses: [
    "meqou-standard-model:def:Q-value-transition",
    "meqou-standard-model:rem:q-integer-mass-formula",
    "meqou-geometry-and-mass:prop:nuclear-groebner-reduction",
    "meqou-standard-model:def:hadron-q-self-correction",
    "meqou-standard-model:prop:hadron-q-self-correction-sign",
    "meqou-geometry-and-mass:def:q-momentum",
  ],
});
