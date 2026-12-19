import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nuclear-word-classification-argument",
  interprets: "conj:nuclear-word-classification",
  title: "Argument for the nuclear word classification (not a proof)",
  uses: ["conj:nuclear-word-classification"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): original wording: \"([which pin the numbers use](#rem:epistemic-status-of-calibrations))\"" },
  ],
});
