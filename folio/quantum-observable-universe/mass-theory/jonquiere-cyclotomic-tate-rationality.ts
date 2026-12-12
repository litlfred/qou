import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jonquiere-cyclotomic-tate-rationality",
  title:
    "General Jonquière Tate-rationality: wrong-parity part of $\\mathrm{Li}_n(\\zeta_K)$ has closed form $-(2\\pi i)^n / n! \\cdot B_n(1/K)$ at every depth",
  lean: {
    ref: "qou:QOU.BraidKnot.JonquiereCyclotomicTateRationality.jonquiere_tate_rationality",
    validation: "not_checked",
  },
  computation: {
    engine: "mpmath",
    script: "computations/jonquiere_cyclotomic_general.py",
    witness:
      "computations/jonquiere-cyclotomic-general.witness.json",
    status: "verified",
  },
  tracking: ["qou-r5wd"],
  provedIn: { cite: "lewin1981", locator: "Jonquière's inversion relation for Li_n(z), evaluated at z = ζ_K" },
  cites: ["lewin1981", "bloch2000", "zagier1986"],
  tags: [
    "jonquiere-inversion",
    "bernoulli-polynomial",
    "tate-rational",
    "cyclotomic",
    "polylogarithm",
    "all-depths",
    "general-form",
    "graded-mikusinski",
    "theorem-level",
  ],
  uses: ["prop:cyclotomic-trilog-imaginary-closed-form"],
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "The displayed inversion formula is Jonquière's, proved in Lewin's monograph; this paper cites it (`provedIn`) and draws the Tate-rationality reading from it." },
    {
      kind: "caveat",
      date: "2026-11-29",
      body:
        "The Lean declaration `jonquiere_tate_rationality` states the inversion formula " +
        "$\\mathrm{Li}_n(\\zeta_K) - (-1)^{n-1}\\mathrm{Li}_n(\\zeta_K^{-1}) = -\\tfrac{(2\\pi i)^n}{n!} B_n(1/K)$ " +
        "over $\\mathbb{C}$, with $\\mathrm{Li}_n$ the series $\\sum_{m \\ge 1} z^m/m^n$; its proof is deferred (`sorry`, cited to Lewin), " +
        "and the conclusions about the Beilinson regulator are not formalised. It replaces a reflexivity `def` that asserted nothing.",
    },
  ],
});
