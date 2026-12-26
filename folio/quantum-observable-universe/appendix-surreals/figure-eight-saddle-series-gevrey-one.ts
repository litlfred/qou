import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:figure-eight-saddle-series-gevrey-one",
  title: "The formal saddle series of the figure-eight Kashaev sum is Gevrey-1, with an explicit radius",
  lean: {
    ref: "qou:QOU.Core.FigureEightGevreyBound.gevrey_one",
    validation: "not_checked",
  },
  uses: ["thm:garoufalidis-zagier-torsion-denominators"],
  cites: ["garoufalidis2018", "garoufalidis-zagier-2024", "garoufalidis-zagier2023"],
  proofs: ["prf:figure-eight-saddle-series-gevrey-one"],
  tags: [
    "surreals",
    "kashaev-invariant",
    "figure-eight-knot",
    "asymptotic-expansion",
    "gevrey",
    "borel-transform",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "New block for a QOU.Core Lean module with no block (bean qou-whlc, epic qou-qm2d). Modules: lean/QOU/Core/FigureEightFormalSaddleSeries.lean, FigureEightFormalSaddleChecks.lean, FigureEightGevreyMajorants.lean, FigureEightGevreyVertices.lean, FigureEightGevreyExponential.lean, FigureEightGevreyInduction.lean, FigureEightGevreyBound.lean (import tree without sorry or axiom; decide +kernel only), plus FigureEightCriticalPoints.lean. Part 1 is gevrey_one (with nu_zAt_le for Z_k); part 2 is gevrey_one_rat; part 3 is FigureEightFormalSaddleSeries.unloggedAt_one … unloggedAt_six; the critical-point remark is FigureEightCriticalPoints.critical_iff, cube_eq_neg_one and sixth_root. The Borel-radius sentence and the bound on the real number D_k are stated as immediate consequences, not as Lean statements. Owner, 2026-12-07: \"do Gevrey-1 bound with an explicit r₀\"; audit docs/audits/2026-12-07-41-gevrey-one-majorant-proof.md.",
    },
    {
      kind: "note",
      date: "2026-12-26",
      body: "Scope: the Lean proves the bound for the series as defined here. That this series is the asymptotic expansion of the Kashaev invariant is the derivation sketched in the proof (Euler–Maclaurin plus Gaussian moments); the Lean checks the definition against the Garoufalidis–Zagier coefficients only for k ≤ 6 (the script blueprint.py agrees to k = 24, not formalised). The large-order law of the coefficients is not claimed. Placement alternative (triage owner call 2): appendix-mass-binding-algorithms after figure-eight-stokes-leading-proof.",
    },
  ],
});
