import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vertex-words-carry-no-strand-sign",
  title: "Products of photon vertices have writhe zero, and no strand of the nucleon word is singled out by its signed crossing number",
  lean: { ref: "qou:QOU.Nuclear.NucleonDownQuarkStrand.vertex_words_every_item" },
  proofs: ["prf:vertex-words-carry-no-strand-sign"],
  uses: ["prop:photon-vertex-class", "def:borromean-baryon"],
  tags: ["photon", "braid-word", "writhe", "linking-number", "nucleon"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.NucleonDownQuarkStrand.vertex_words_every_item (QOU/Nuclear/VertexWordsEveryItem.lean); before, it named wordChar_gammaGamma only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, neutron-proton cluster). Lean, sorry-free: `NucleonDownQuarkStrand.wordChar_gammaGamma` and `GammaGammaWordSelection.writhe_eq_zero` (a), `quark_letter_not_gammaGamma` (b), `core_pure`, `core_linking_zero`, `core_strand_writhe_zero` (c). The Lean indices start at 0." },
  ],
});
