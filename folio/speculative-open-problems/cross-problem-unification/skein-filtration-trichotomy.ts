import { remark } from "../../schema/builders";

export default remark({
  label: "rem:skein-filtration-trichotomy",
  title: "Length-filtration trichotomy on abstract observation systems, and why sharing a type does not couple problems",
  interprets: "conj:qou-p-neq-np",
  lean: {
    ref: "qou:QOU.InformationTheory.SkeinObservationBridge",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:thm:q-affine-convergence",
    "conj:qou-p-neq-np",
    "conj:p-vs-np-boundary",
    "meqou-standard-model:def:computational-horizon",
  ],
  tags: ["skein", "filtration", "collatz", "P-vs-NP", "navier-stokes"],
});
