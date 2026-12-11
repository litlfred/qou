import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:b1-figure-8-row-theorem",
  renamedFrom: ["prop:b1-figure-8-row-theorem"],
  tracking: ["qou-me6g", "qou-c6tz"],
  title:
    "The depth correspondence at the figure-8 row, given the trace evaluation (Bloch--Suslin + Murakami--Murakami)",
  uses: ["conj:b1-soft-sharpness-theorem"],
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
    "graded-mikusinski",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean: the earlier encoding was a context class whose fields were the conclusion, so it said nothing about the claim; it is in fsh-guts at retired-lean/empty-conjecture-lean-2026-12-11/ (owner card 2026-12-11, \"Retire Lean + beans (Recommended)\"). The conjecture stands with no Lean link until its objects exist; the missing objects are tracked by qou-c6tz. Its argument block prf:b1-figure-8-row-theorem went to fsh-guts with it (retired-blocks/appendix-surreals/2026-12-11-empty-lean/)." },
    { kind: "status", date: "2026-12-08", body: "Demoted from prop: to conj: (owner card 2026-12-08, 'Fix all 16 in one math PR'). The Lean ref returns the two fields of the uninstantiated class B1Figure8RowContext and is kept as the statement of the conjecture's formal shadow; the generation statement, the trace evaluation and the depth-2 identification it rests on are not formalised. Tracking: qou-me6g." },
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
