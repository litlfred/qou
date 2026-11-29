import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cl3-zeta5-orbit-sum-identity",
  title:
    "Cl$_3$(2$\\pi$/5) + Cl$_3$(4$\\pi$/5) = $-$(12/25)$\\zeta$(3) — depth-3 reduces to a 1-dim antisymmetric generator",
  lean: {
    ref: "qou:QOU.BraidKnot.Cl3Zeta5OrbitSum.orbit_sum_identity",
    validation: "not_checked",
  },
  computation: {
    engine: "mpmath",
    script: "computations/cl3_zeta5_orbit_sum.py",
    witness:
      "computations/cl3-zeta5-orbit-sum.witness.json",
    status: "verified",
  },
  uses: ["prop:bring-trilog-imaginary-tate-rational"],
  cites: ["bloch2000", "zagier1986"],
  tags: [
    "orbit-sum",
    "depth-3-reduction",
    "Cl3-zeta5",
    "antisymmetric-generator",
    "borel-rank-2",
    "graded-mikusinski",
    "theorem-level",
    "50-dps-numerical",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `orbit_sum_identity` proves only the rational identity $(5^{-2} - 1)\\zeta(3) = -\\tfrac{24}{25}\\zeta(3)$ for a formal $\\zeta(3)$, which is the full orbit sum over $k = 1, \\dots, 4$; its identification with Clausen values and the halving to $\\mathrm{Cl}_3(2\\pi/5) + \\mathrm{Cl}_3(4\\pi/5) = -\\tfrac{12}{25}\\zeta(3)$ by evenness of $\\mathrm{Cl}_3$ are not formalised." },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The identity is rational in a formal `zeta3` and its proof is " +
        "`field_simp`/`ring`, so the *statement* is algebraic; the `ℝ` " +
        "enters only because `cl3OrbitSumPredicted` is `ℝ`-typed upstream " +
        "in `QOU.Infra.Polylogarithm`, where `Cl_3` is a real " +
        "Clausen-function value. Genericising would mean moving the " +
        "upstream definition to a generic `[Field R]`, which is a " +
        "cross-module change and is deliberately not done here.",
    },
  ],
});
