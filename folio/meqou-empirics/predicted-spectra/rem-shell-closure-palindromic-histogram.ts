import { remark } from "../../schema/builders";

export default remark({
  label: "rem:shell-closure-palindromic-histogram",
  title: "Palindromic word-length histograms of the computed builds at A = 4, 6",
  interprets: "meqou-standard-model:prop:shell-closure-normal-form",
  uses: ["meqou-standard-model:prop:shell-closure-normal-form"],
  tags: ["shell-closure", "normal-form", "poincare-polynomial", "computation", "open-derivation"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): Histograms from the script `pruned-normal-forms.py`; palindrome check: Lean `he4_palindrome`, `li6_palindrome`." },
    { kind: "status", date: "2026-12-11", body: "Former part (ii) of `prop:shell-closure-normal-form`, moved here by the result-completeness drain (owner standing rule 2026-12-11, rule 3): the histograms are computed data, and the palindrome is checked on the lists (`he4_palindrome`, `li6_palindrome` in `shell-closure-normal-form.lean`)." },
  ],
});
