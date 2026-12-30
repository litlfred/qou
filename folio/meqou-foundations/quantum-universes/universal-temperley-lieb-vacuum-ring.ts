import { example } from "../../schema/builders";

export default example({
  label: "ex:universal-temperley-lieb-vacuum-ring",
  title: "The universal Temperley–Lieb model: vacuum ring ℤ[d] and the four-strand Gram matrix",
  tags: ["temperley-lieb", "vacuum-ring", "example", "pre-transcription"],
  lean: {
    ref: "qou:QOU.HeckeTemperleyLieb.Meander.universal_temperley_lieb_every_item",
    validation: "not_checked",
  },
  uses: ["cor:vacuum-ring", "def:categorical-trace", "def:snake-identity"],
  cites: ["kauffman-lins1994", "turaev1994", "difrancesco-golinelli-guitter1997"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.HeckeTemperleyLieb.Meander.universal_temperley_lieb_every_item (HeckeTemperleyLieb/UniversalTemperleyLiebEveryItem.lean); before, it named four_strand_gram only. The four-strand Gram matrix is proved in every linear monoidal category with a snake sign, and the meander determinant for every number of strands over every commutative ring (HeckeTemperleyLieb/MeanderArcs, MeanderGram, MeanderRecursion, MeanderDeterminant); it was cited before. The bibliographic data of the reference were checked against arXiv hep-th/9602025. Axioms propext, Classical.choice, Quot.sound at most. Issue #21345." },
    { kind: "note", date: "2026-12-10", body: "Owner cards 2026-12-10, verbatim: \"Example block (Recommended)\" (End(𝟙) ≅ ℤ[d] as an example, never an axiom) and \"Yes, n = 4 + cite general n (Recommended)\". Lean: `four_strand_gram` (Gram entries with snake sign ν, determinant d²(d²−1) when ν² = 1) and `independent_of_gram_unit`, in QOU/PreTranscription/T2TemperleyLiebGram.lean, entries written out. The bar involution q ↦ q⁻¹ fixes d = −(q + q⁻¹); its symmetric/skew folding is QOU.PreTranscription.BarInvolutionCosymmetryFolding. (Superseded 2026-12-28: the general-n determinant is now proved.) The general-n meander Gram determinant is cited, not proved here; the reference was not re-checked online (bib entry marked unverified)." },
  ],
});
