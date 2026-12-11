import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-fourier",
  defines: ["categorical-fourier"],
  title: "Categorical Fourier transform",
  tags: ["hopf-algebra", "grouplike", "monoidal-functor", "fourier", "peter-weyl", "tannakian"],
  lean: { ref: "qou:QOU.CategoricalFourier",
    validation: "not_checked",
  },
  uses: [
    "def:categorical-laplace",
    "conj:categorical-laplace-monoidal",
    "def:q-exponential",
    "def:categorical-trace",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module " +
        "`quantum-observable-universes/categorical-fourier-transform.lean` " +
        "uses `Complex.*`. These are real-analytic constructs with no " +
        "generic-`CommRing` counterpart, so the `ℝ` specialisation is " +
        "forced by the statement itself rather than chosen. The block " +
        "therefore sits on the archimedean side of the §7c wall by " +
        "construction.",
    },
    {
      kind: "note",
      date: "2026-12-11",
      body:
        "The prose is now stated over any ground ring containing a square root of -1, with the " +
        "categorical trace and the q-exponential (no Tannaka–Krein). The Lean module is still the " +
        "archimedean specialisation; a ring-level Lean statement is not yet written.",
    },
  ],
});
