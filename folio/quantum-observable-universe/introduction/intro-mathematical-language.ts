import { prose } from "../../schema/builders";

// §0.3 Mathematics (owner, 2026-11-30): category theory as the language, the
// central thesis, the relational (Leibniz) chain on H_n(q), and the categorical
// recovery of Dirac operator, Lagrangian and action. The paragraphs were in
// the opening of the former Overview (sec:introduction-overview, now
// sec:introduction-philosophical-ramblings), moved unchanged.
export default prose({
  label: "sec:introduction-mathematics",
  meta: { position: "opening" },
  cites: [
    "leibniz-clarke1717",
    "earman1989",
    "gelfand-naimark1943",
    "segal1947",
    "rieffel1999",
    "barbour-bertotti1982",
    "rovelli1996",
  ],
  authorNotes: [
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
