import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nuclear-word-classification-argument",
  interprets: "conj:nuclear-word-classification",
  title: "Argument for the nuclear word classification (not a proof)",
  uses: ["conj:nuclear-word-classification"],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "Moved out of the prose, which keeps no history (bean qsb4): \"(The word σ_0σ_1^{-1}σ_0^{-1}σ_1 given here before closes to the unknot: by cyclicity and σ_1σ_0σ_1^{-1} = σ_0^{-1}σ_1σ_0 its trace equals tr_M(σ_0^{-1}σ_1).)\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): original wording: \"([which pin the numbers use](#rem:epistemic-status-of-calibrations))\"" },
  ],
});
