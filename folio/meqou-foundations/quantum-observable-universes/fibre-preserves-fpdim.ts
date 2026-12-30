import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:fibre-preserves-fpdim",
  title: "The fibre functor preserves Frobenius–Perron dimension (Kesten form of N46)",
  lean: { ref: "qou:QOU.BraidsAndKnots.FibreCoamenability.rank_eq_two_of_FPdim" },
  uses: ["conj:fibre-polynomial-growth", "prop:fibre-functors-from-forms"],
  cites: ["kyed2008", "banicavergnioux2009", "egno2015"],
  tags: ["fibre-functor", "growth", "named-choice", "conditional", "coamenability"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-13",
      body: "**Principle, not derived.** Owner 2026-12-13 (thread 'Close fundamental named choices'): \"do so on coamenable\", \"we just have the ∫_A\", \"write kesten in braided monoidoal. update paper. prove assertions in len\". The Lean class `FibrePreservesFPdim` has no instance. Items 1 to 4 are proved, sorry-free (QOU/BraidsAndKnots/FibreCoamenability.lean, FibreCoamenabilityDischarge.lean). The count dim Hom(1, V^{⊗2k}) = Cat_k for Temperley–Lieb is cited, not formalised. Record: docs/audits/2026-12-13-fundamental-named-choices.md. Tracking bean qou-jenr.",
    },
  ],
});
