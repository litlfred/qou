import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:fibre-preserves-fpdim",
  title: "The fibre functor preserves Frobenius–Perron dimension (Kesten form of N46)",
  lean: { ref: "qou:QOU.BraidsAndKnots.FibreCoamenability.rank_eq_two_of_FPdim" },
  uses: ["conj:fibre-polynomial-growth"],
  cites: ["kyed2008", "banicavergnioux2009", "egno2015", "bichon2003"],
  tags: ["fibre-functor", "growth", "named-choice", "conditional", "coamenability"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-13",
      body: "**Principle, not derived.** Owner 2026-12-13 (thread 'Close fundamental named choices'): \"do so on coamenable\", \"we just have the ∫_A\", \"write kesten in braided monoidoal. update paper. prove assertions in len\". The Lean class `FibrePreservesFPdim` has no instance. Items 1 to 4 are proved, sorry-free (QOU/BraidsAndKnots/FibreCoamenability.lean, FibreCoamenabilityDischarge.lean). The count dim Hom(1, V^{⊗2k}) = Cat_k for Temperley–Lieb is cited, not formalised. Record: docs/audits/2026-12-13-fundamental-named-choices.md. Tracking bean qou-jenr.",
    },
    { kind: "note", date: "2026-12-27", body: "Lean for the Temperley–Lieb count: `QOU.BraidsAndKnots.FibreCoamenabilityTL.tlHom_eq_catalan` (`QOU/BraidsAndKnots/FibreCoamenabilityTL.lean`) proves dim Hom(1, V^{⊗2k}) = C_k for the 2-dimensional U_q(sl₂) module at real q = t², t > 0, t ≠ 1, as the dimension of the invariants of V^{⊗2k}. So the count is formalised at those q, not at every generic q. On these counts, `tl_coamenable_iff_eq_two_rep` is item 2 (for n ≥ 2, co-amenable iff n = 2), and `coamenable_iff_gkFinite` makes it equivalent, given `CupHilbert`, to finite GK dimension of the vacuum ring. Co-amenability stays a premise." },
  ],
});
