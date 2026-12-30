import { remark } from "../../schema/builders";

export default remark({
  label: "rem:dressed-quark-numerology-at-q0",
  title: "Dressed-quark numerology at $q_0$",
  tags: [
    "flavor",
    "dressing",
    "quark-mass",
    "numerology",
    "q0",
  ],
  interprets: "meqou-standard-model:prop:flavor-dressed-mass-from-aether-split",
  uses: ["meqou-standard-model:thm:flavor-mass-splitting-bound", "meqou-standard-model:lem:pair-skein-mass-formula", "meqou-standard-model:ident:flavor-split-aether-mass"],
});
