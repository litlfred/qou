import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-wick-rotation",
  title: "The categorical Wick rotation",
  lean: {
    ref: "qou:QOU.WickRotation.categorical_wick_rotation",
    validation: "leanok",
  },
  uses: ["def:categorical-laplace", "def:categorical-fourier"],
  proofs: ["prf:categorical-wick-rotation"],
  cites: ["kauffman1987"],
  tags: ["wick-rotation", "laplace", "fourier", "braiding"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean qou-ud3o. Lean: `lean/QOU/Core/CategoricalWickRotation.lean` and `lean/HeckeTemperleyLieb/TLRectMirror.lean`. The hypotheses hold in the group ring of the Gaussian integers (`gaussian_isRealFamily`), where the crossing at i is not its own inverse (`gaussian_crossing_ne_inv`). `conjReverse` states clause 2 as a braided functor to the reverse braiding.",
    },
  ],
});
