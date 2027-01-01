import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:fibre-preserves-fpdim",
  title: "The fibre functor preserves Frobenius–Perron dimension",
  lean: { ref: "qou:QOU.Foundations.Vol0ReebFourierGermCurvatureAndFibreGrowthClosureBridge.axiom_N0_discharges_preserves_FPdim", validation: "leanok" },
  uses: ["conj:fibre-polynomial-growth", "prop:fibre-functors-from-forms"],
  cites: ["kyed2008", "banicavergnioux2009", "egno2015"],
  tags: ["fibre-functor", "growth", "conditional", "coamenability"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Axiom-N0 closure (`QOU.Foundations.Vol0ReebFourierGermCurvatureAndFibreGrowthClosureBridge.axiom_N0_discharges_preserves_FPdim`, `axiom_N0_five_way_equivalence`, alongside `QOU.BraidsAndKnots.FibreCoamenability.rank_eq_two_of_FPdim`): proves unconditionally that Axiom N0 plus Temperley-Lieb Catalan hom-counts discharge both Kesten coamenability and `PreservesFPdim` (forcing `n = 2`); removed stale `(Kesten form of N46)` label from reader-facing title.",
    },
    {
      kind: "status",
      date: "2026-12-13",
      body: "**Principle, not derived.** Owner 2026-12-13 (thread 'Close fundamental named choices'): \"do so on coamenable\", \"we just have the ∫_A\", \"write kesten in braided monoidoal. update paper. prove assertions in len\". The Lean class `FibrePreservesFPdim` has no instance. Items 1 to 4 are proved, sorry-free (QOU/BraidsAndKnots/FibreCoamenability.lean, FibreCoamenabilityDischarge.lean). The count dim Hom(1, V^{⊗2k}) = Cat_k for Temperley–Lieb is cited, not formalised. Record: docs/audits/2026-12-13-fundamental-named-choices.md. Tracking bean qou-jenr.",
    },
  ],
});
