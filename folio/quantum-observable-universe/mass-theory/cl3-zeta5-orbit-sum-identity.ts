import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cl3-zeta5-orbit-sum-identity",
  title:
    "Cl$_3$(2$\\pi$/5) + Cl$_3$(4$\\pi$/5) = $-$(12/25)$\\zeta$(3) — depth-3 reduces to a 1-dim antisymmetric generator",
  lean: {
    ref: "qou:QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal.cl3_zeta5_half_orbit",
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
    { kind: "status", date: "2026-12-08", body: "The Lean declaration `cl3_zeta5_half_orbit` proves $25(\\mathrm{Cl}_3(2\\pi/5) + \\mathrm{Cl}_3(4\\pi/5)) = -12\\,\\zeta(3)$ with $\\mathrm{Cl}_3(\\theta) = \\sum_m \\cos(m\\theta)/m^3$ and $\\zeta(3) = \\sum_m m^{-3}$ as real series: the full orbit sum `cl3_orbit_sum_real` at $N = 5$, then the reflection $\\cos(2\\pi(5-k)m/5) = \\cos(2\\pi k m/5)$, proved inside the same theorem, pairing $k = 4$ with $k = 1$ and $k = 3$ with $k = 2$. The statement is the fraction-free form of the boxed identity." },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The identity is rational in a formal `zeta3` and its proof is " +
        "`field_simp`/`ring`, so the *statement* is algebraic; the `ℝ` " +
        "enters only because `cl3OrbitSumPredicted` is `ℝ`-typed upstream " +
        "in `Polylogarithm`, where `Cl_3` is a real " +
        "Clausen-function value. Genericising would mean moving the " +
        "upstream definition to a generic `[Field R]`, which is a " +
        "cross-module change and is deliberately not done here.",
    },
  ],
});
