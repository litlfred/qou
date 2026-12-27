import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-fourier",
  defines: ["categorical-fourier"],
  title: "Categorical Fourier transform",
  tags: ["hopf-algebra", "grouplike", "monoidal-functor", "fourier", "peter-weyl", "tannakian"],
  lean: { ref: "qou:QOU.Core.MomentTransformUnique.fourier" },
  uses: [
    "def:categorical-laplace",
    "prop:categorical-laplace-dual",
    "def:q-exponential",
    "def:categorical-trace",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body:
        "The Lean definition is now stated over any commutative ring, with the trace pairing and the " +
        "q-exponential coefficients. It replaces a structure whose convolution law was quantified over " +
        "every operation, which forced its projections to be constant.",
    },
  ],
});
