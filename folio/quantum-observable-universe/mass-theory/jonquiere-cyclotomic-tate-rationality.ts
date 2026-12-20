import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jonquiere-cyclotomic-tate-rationality",
  title:
    "General Jonquière Tate-rationality: wrong-parity part of $\\mathrm{Li}_n(\\zeta_K)$ has closed form $-(2\\pi i)^n / n! \\cdot B_n(1/K)$ at every depth",
  lean: {
    ref: "qou:QOU.Transcendental.BraidKnotOctonion.JonquiereCyclotomicTateRationalityReal.jonquiere_tate_rationality_complex",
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
    { kind: "status", date: "2026-12-15", body: "`lean.ref` now points at `jonquiere_tate_rationality_complex` (`QOU/Transcendental/BraidKnotOctonion/JonquiereCyclotomicTateRationalityReal.lean`), which proves the displayed inversion formula over $\\mathbb{C}$ for $n \\ge 2$, $K \\ge 2$, with $\\mathrm{Li}_n$ the series, from Mathlib's Fourier series of the Bernoulli polynomials; no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound` only. The Beilinson-regulator reading is still not formalised. Bean qou-r5wd." },
    { kind: "status", date: "2026-12-08", body: "The displayed inversion formula is Jonquière's, proved in Lewin's monograph; this paper cites it (`provedIn`) and draws the Tate-rationality reading from it." },
    {
      kind: "caveat",
      date: "2026-11-29",
      body:
        "[Superseded 2026-12-15: the formula is now proved, see the 2026-12-15 status note.] The Lean declaration `jonquiere_tate_rationality` states the inversion formula " +
        "$\\mathrm{Li}_n(\\zeta_K) - (-1)^{n-1}\\mathrm{Li}_n(\\zeta_K^{-1}) = -\\tfrac{(2\\pi i)^n}{n!} B_n(1/K)$ " +
        "over $\\mathbb{C}$, with $\\mathrm{Li}_n$ the series $\\sum_{m \\ge 1} z^m/m^n$; its proof is deferred (`sorry`, cited to Lewin), " +
        "and the conclusions about the Beilinson regulator are not formalised. It replaces a reflexivity `def` that asserted nothing.",
    },
  ],
});
