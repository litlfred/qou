import { definition } from "../../schema/builders";

export default definition({
  label: "def:depth-one-transseries",
  defines: ["depth-one-transseries"],
  lean: {
    ref: "qou:QOU.Observations.TransseriesDepthOne.Trans",
    validation: "not_checked",
  },
  title: "Depth-one transseries: perturbative and instanton sectors in one Hahn series",
  tags: [
    "resurgence",
    "transseries",
    "hahn-series",
    "instanton",
    "archimedean-bridge",
  ],
  uses: ["def:ecalle-borel-resummation"],
  cites: ["ecalle1981", "costin2020"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "**Proved sorry-free** (bean `qou-tr5s`, stage 1). Lean file " +
        "`QOU/Observations/TransseriesDepthOne.lean`, namespace " +
        "`QOU.Observations.TransseriesDepthOne`: the type `Trans` (Mathlib " +
        "`HahnSeries (V ×ₗ ℤ) R`), the monomial `mono`, and `mono_mul` " +
        "(monomials multiply by adding exponents). Axioms: `propext`, " +
        "`Classical.choice`, `Quot.sound`.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body:
        "Depth one only: no iterated exponentials and no logarithms. Resummation " +
        "of a transseries (the analytic step that turns it into a function) is " +
        "not part of this block; it is the Écalle–Borel step and stays cited.",
    },
  ],
});
