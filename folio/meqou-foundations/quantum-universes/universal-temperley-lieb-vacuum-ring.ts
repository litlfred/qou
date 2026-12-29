import { example } from "../../schema/builders";

export default example({
  label: "ex:universal-temperley-lieb-vacuum-ring",
  title: "The universal Temperley–Lieb model: vacuum ring ℤ[d] and the four-strand Gram matrix",
  tags: ["temperley-lieb", "vacuum-ring", "example", "pre-transcription"],
  lean: {
    ref: "qou:QOU.PreTranscription.T2TemperleyLiebGram.four_strand_gram",
    validation: "not_checked",
  },
  uses: ["cor:vacuum-ring", "def:categorical-trace", "def:snake-identity"],
  cites: ["kauffman-lins1994", "turaev1994", "difrancesco-golinelli-guitter1997"],
  authorNotes: [
    { kind: "note", date: "2026-12-10", body: "Owner cards 2026-12-10, verbatim: \"Example block (Recommended)\" (End(𝟙) ≅ ℤ[d] as an example, never an axiom) and \"Yes, n = 4 + cite general n (Recommended)\". Lean: `four_strand_gram` (Gram entries with snake sign ν, determinant d²(d²−1) when ν² = 1) and `independent_of_gram_unit`, in QOU/PreTranscription/T2TemperleyLiebGram.lean, entries written out. The bar involution q ↦ q⁻¹ fixes d = −(q + q⁻¹); its symmetric/skew folding is QOU.PreTranscription.BarInvolutionCosymmetryFolding. The general-n meander Gram determinant is cited, not proved here; the reference was not re-checked online (bib entry marked unverified)." },
  ],
});
