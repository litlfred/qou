import { remark } from "../../schema/builders";

export default remark({
  label: "rem:chern-character-dimension-factorisation",
  title: "The categorical dimension factors through the Chern character",
  interprets: "def:chern-character",
  uses: ["def:chern-character", "def:rigid-monoidal-category", "def:categorical-trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:chern-character (bean cldt, clarity-defn-tight): the factorisation dim = ev ∘ ch (Lean QOU.GrothendieckChern.dimQK0_eq_evDimQ_chernCharacter) and the semisimple block presentation, unchanged." },
  ],
});
