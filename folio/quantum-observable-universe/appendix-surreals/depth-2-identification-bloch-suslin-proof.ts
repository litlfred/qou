import { proof } from "../../schema/builders";

export default proof({
  label: "prf:depth-2-identification-bloch-suslin",
  title: "Argument for the depth-2 identification (Bloch–Suslin)",
  uses: ["conj:depth-2-identification-bloch-suslin"],
  cites: ["suslin1991"],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "Bean qsb4: the group defined in Step 1 was the pre-Bloch group P(F) (symbols modulo the five-term relation) under the name Bloch group. Suslin's theorem is about the kernel of {x} -> x ∧ (1-x) in it. The definition and the domain of the regulator are corrected, and the condition on the combinations is added to the scope. The conjecture is unchanged." },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Bean qou-df74 verified on origin/main (d7e1269e1e0): the earlier duplicated inline Proposition heading on `conj:depth-2-identification-bloch-suslin` is already absent (`0` duplicated headings), while the `(forall draft nabla # +)` tokens seen in raw `pdftotext` dumps come from the intentional right-margin `\\blockannot` (`\\marginnote`) icon strip in `paper-preamble.tex` (already stripped in standalone block previews via `stripAnnotations()` in `generate-block-tex.ts`).",
    },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «cited \\cite{suslin1991}; Lean statement pending. The composed map»" },
  ],
});
