import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Statement trimmed (owner-approved): the independence and dimension-count paragraph moved to rem:cyclotomic-orbit-sum-all-depths-dimension. The Lean orbit_sum_all_depths still has a sorry." },
    {
      kind: "caveat",
      date: "2026-11-29",
      body:
        "The Lean declaration `orbit_sum_all_depths` states the orbit-sum identity for the Glaisher–Clausen series " +
        "$\\mathrm{Cl}_n(\\theta) = \\sum_{m \\ge 1} \\cos(m\\theta)/m^n$ (odd $n$) or $\\sum_{m \\ge 1} \\sin(m\\theta)/m^n$ (even $n$) " +
        "with $\\zeta(n) = \\sum_{m \\ge 1} m^{-n}$, over $\\mathbb{R}$; its proof is deferred (`sorry`, cited to Lewin), " +
        "so the identity is stated in Lean but not proved there. It replaces a reflexivity `def` that asserted nothing.",
    },
  ],
  label: "prop:cyclotomic-orbit-sum-all-depths",
  uses: ["prop:jonquiere-cyclotomic-tate-rationality", "prop:cyclotomic-cl3-orbit-sum-general"],
  title:
    "General orbit-sum at every depth: $\\sum_k \\mathrm{Cl}_n(2\\pi k/N) = (N^{1-n} - 1)\\zeta(n)$ for $n$ odd, $0$ for $n$ even",
  lean: {
    ref: "qou:QOU.BraidKnot.CyclotomicOrbitSumAllDepths.orbit_sum_all_depths",
    validation: "not_checked",
  },
  computation: {
    engine: "mpmath",
    script: "computations/jonquiere_cyclotomic_general.py",
    witness:
      "computations/jonquiere-cyclotomic-general.witness.json",
    status: "verified",
  },
  cites: ["bloch2000", "zagier1986"],
  tags: [
    "multiplication-formula",
    "orbit-sum",
    "all-depths",
    "general-form",
    "polylogarithm",
    "cyclotomic",
    "graded-mikusinski",
    "theorem-level",
  ],
});
