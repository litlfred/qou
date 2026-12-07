import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:b1-figure-8-row-theorem",
  title:
    "The depth correspondence at the figure-8 row, given the trace evaluation (Bloch--Suslin + Murakami--Murakami)",
  lean: {
    ref: "qou:QOU.AppendixSurreals.B1Figure8RowTheorem.b1_figure_8_row",
    validation: "not_checked",
  },
  uses: ["prop:b1-soft-sharpness-theorem"],
  proofs: ["prf:b1-figure-8-row-theorem"],
  cites: [
    "murakami-murakami2001",
    "andersen-hansen2006",
    "murakami2008-acta-vietnam",
    "bloch2000",
    "suslin1991",
    "thurston1978",
  ],
  tags: [
    "B1-discharge",
    "figure-8-knot",
    "volume-conjecture-discharged",
    "bloch-suslin",
    "murakami-murakami",
    "theorem-level",
    "graded-mikusinski",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `b1_figure_8_row` proves, from an assumed context, only that the depth index of $4_1$ is $2$ and that its Bloch–Wigner value is nonzero; that $\\tau_{\\mathrm{arch}}(e_{(2,2)}\\cdot\\mathrm{Li}_2^q(\\zeta_6))$ generates $[\\mathrm{Vol}(4_1)]$ in $\\mathcal{P}_2/\\mathcal{P}_1$ is not formalised." },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "`B1Figure8RowContext.bloch_wigner_4_1` is the Bloch–Wigner " +
        "dilogarithm value `Im D_2(e^{iπ/3})` at the figure-8 shape " +
        "parameter — the Faddeev volume of `4_1`. That is transcendental, " +
        "so `ℝ` is forced; the companion `depth_4_1` is a plain `ℕ` " +
        "filtration index and carries no archimedean content.",
    },
  ],
});
