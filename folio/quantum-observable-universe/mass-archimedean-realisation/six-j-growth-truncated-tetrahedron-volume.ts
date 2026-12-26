import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:six-j-growth-truncated-tetrahedron-volume",
  title:
    "Costantino's theorem: the growth of quantum $6j$-symbols of hyperbolic type is twice the volume of a truncated tetrahedron",
  lean: {
    ref: "qou:QOU.HyperbolicVolume.TruncatedTetrahedron.sixJVolume",
    validation: "not_checked",
  },
  cites: ["costantino2007"],
  proofs: ["prf:six-j-growth-truncated-tetrahedron-volume"],
  tags: [
    "quantum-6j-symbol",
    "truncated-tetrahedron",
    "hyperbolic-volume",
    "schlafli-formula",
    "lobachevsky-function",
    "volume-conjecture",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "New block for a QOU.Core Lean module with no block (bean qou-whlc, epic qou-qm2d). " +
        "Module: lean/QOU/Transcendental/HyperbolicVolume/TruncatedTetrahedron/Theorem.lean (statement SixJVolume in Statement.lean), " +
        "with the algebraic parts in lean/QOU/Core/HyperbolicVolume/{SixJSymbol, TruncatedChain, TruncatedCorners, TruncatedGram, " +
        "TruncatedRegions, TruncatedRel, TruncatedSchlafli, CriticalAngles, LorentzReflection, LorentzVectors, HoroForm}.lean; no sorry and no axiom " +
        "(lexical scan of both folders, comments stripped). The whole statement is sixJVolume : SixJVolume (the lean.ref). " +
        "Steps: sixJVolume_iff (the theorem is equivalent to the volume formula; uses exists_admissible, exists_isMaxOn_phase, " +
        "tendsto_growth); tendsto_growth (growth of the 6j-symbols, via norm_trailingCoeff, racahTerm_root, tendsto_log_regFact, " +
        "tendsto_log_sum); exists_isTruncated with isAngles_of_hyperbolic (existence of the tetrahedron); two_mul_vol_eq_sixJRate " +
        "(volume formula, via vol_of_isTruncated, twoVol_eq_rate, twoVol_eq_rate_of_ne, hasDerivAt_twoVol, twoVol_zero, rate_half). " +
        "Finiteness of the volume is proved separately, by two_mul_vol_frame (Volume/FrameVolume.lean). " +
        "Definition 3.2 of the source misprints the third vertex triple as (3,2,5); it is (3,1,5), as in Definition 3.1 (noted in Statement.lean). " +
        "The narrative bounds the number of terms of the z-sum by n; the Lean (tendsto_log_sum) uses the weaker bound 3n, which suffices. The source quotes the volume formula of Murakami-Yano and Ushijima; " +
        "the Lean proves it from Schläfli's formula instead. Bib keys for Murakami-Yano, Ushijima and Milnor's Schläfli paper are not in references.bib, so the names stay in words without \\cite.",
    },
  ],
});
