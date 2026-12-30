import { introduction } from "../../schema/builders";

// §0.1 Philosophical Ramblings (owner, 2026-11-30): the observations and the
// motivation (Einstein, Heisenberg, Wigner, Leibniz, Noether) for the
// axiomatic definitions and the choice of mathematical tools. This is the
// whole opening of the former Overview (sec:introduction-overview), moved
// unchanged (owner card 2026-12-01, "All in ramblings").
export default introduction({
  label: "prose:intro-philosophical-ramblings",
  renamedFrom: ["sec:introduction-overview", "sec:introduction-philosophical-ramblings"],
  meta: { position: "opening" },
  uses: [
    "prop:transcription-fibre-rank-two",
    "meqou-annexes:prop:colour-strand-count",
    "sec:introduction-named-choices",
  ],
  // Epigraph (Born) at the head of the block (owner, 2026-12-07). It enters no proof.
  cites: [
    "born1978",
    "wigner1960",
    "heisenberg1958",
    "leibniz-clarke1717",
    "earman1989",
    "tannaka1939",
    "takesaki1970",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-03",
      body:
        "Rewritten in plain language (owner, 2026-12-03): physical intuition first, then " +
        "transcription as the point where counting starts. Two technical passages left this " +
        "block and still need a home: the trace-radical / Temperley-Lieb / Rieffel / " +
        "Barbour-Bertotti / Rovelli / Fefferman paragraph, and the Dirac operator / " +
        "Lagrangian / action paragraph. Their text is kept in the PR description.",
    },
    {
      kind: "note",
      date: "2026-11-24",
      body:
        "Stop 1 of the three-stop Leibniz relational spine (bean qou-wywz). " +
        "The complex algebra isomorphism H_n(q)/rad(wtrace) ≃ₐ[ℂ] TL_n(q + q⁻¹) at generic " +
        "q ≠ 0 is proved in `QOU.SchurWeyl.JimboKernelGeneric.traceQuotTLEquivComplex` " +
        "(wired at `ex:rieffel-quotient-temperley-lieb`), and Rieffel's metric Identity of " +
        "Indiscernibles and trace-radical descent are proved in " +
        "`QOU.InformationTheory.FiniteRieffelQuantumMetric` (wired at " +
        "`rem:rieffel-metric-quotient-faithfulness`).",
    },
  ],
});
