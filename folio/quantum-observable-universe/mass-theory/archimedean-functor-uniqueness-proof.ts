import { proof } from "../../schema/builders";

export default proof({
  label: "prf:archimedean-functor-uniqueness",
  renamedFrom: ["rem:archimedean-functor-uniqueness-sketch"],
  title: "Proof of uniqueness of the archimedean realization functor",
  uses: ["prop:archimedean-functor-uniqueness", "conj:dilogarithm-archimedean-limit"],
  cites: ["suslin1991", "bloch2000"],
  lean: { ref: "qou:QOU.Archimedean.archimedean_functor_eq_blochD" },
});
