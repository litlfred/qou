import { remark } from "../../schema/builders";

export default remark({
  label: "rem:chern-character-dimension-factorisation",
  lean: { ref: "qou:MathlibExt.ChernCharacterDimension.chern_dimension_every_item" },
  title: "The categorical dimension factors through the Chern character",
  interprets: "def:chern-character",
  uses: ["def:chern-character", "def:rigid-monoidal-category", "def:categorical-trace", "meqou-annexes:rem:glossary-pivotal-category"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxg. Second reading: the theorem states that the projections onto the V_lambda are orthogonal central idempotents." },
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxg. Second reading: p_lambda splits through one copy of V_lambda (in a block with multiplicity n the central idempotent has class n[id]); the pivotal structure of Rep(SU(2)) is named, and the Lean theorem has its trace and the one of the other structure." },
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxg. Lean: MathlibExt/ChernCharacterDimension.lean, over every commutative ring; the set of blocks need not be finite. The page now names the pivotal structure that the trace needs." },
    { kind: "status", date: "2026-12-25", body: "Split from def:chern-character (bean cldt, clarity-defn-tight): the factorisation dim = ev ∘ ch (Lean QOU.GrothendieckChern.dimQK0_eq_evDimQ_chernCharacter) and the semisimple block presentation, unchanged." },
  ],
});
