import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:feynman-history-vs-spectral-collapse",
  title:
    "Folded-walk history sum, two-row Schur--Weyl sector collapse, and Gelfand--Tsetlin eigenbasis dichotomy",
  lean: {
    ref: "qou:QOU.MassTheory.FeynmanHistoryVsSpectralCollapse.feynman_history_vs_spectral_collapse_package",
    validation: "leanok",
  },
  proofs: ["prf:feynman-history-vs-spectral-collapse"],
  uses: ["meqou-geometry-and-mass:thm:hecke-folded-walk-spectral-collapse", 
    "meqou-foundations:thm:folded-walk-jet-cutoff-and-interval-pruner",
    "meqou-geometry-and-mass:prop:h3-markov-wenzl-weights",
    "meqou-foundations:lem:feynman-eigenbasis-decomposition",
    "meqou-foundations:def:feynman-trace-collapse",
    "meqou-geometry-and-mass:lem:feynman-markov-identification",
    "meqou-geometry-and-mass:prop:feynman-categorical-trace",
  ],
  cites: [
    "feynman1948",
    "jones1987",
    "wenzl1988",
    "hoefsmit1974",
    "okounkov-vershik1996",
    "ram2006",
  ],
  tags: [
    "feynman",
    "path-integral",
    "hecke-algebra",
    "markov-trace",
    "schur-weyl",
    "jucys-murphy",
    "gelfand-tsetlin",
    "hoefsmit",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Machine-checked at Stage T2 over arbitrary `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]` binders, `0` `field_simp`, `0` `ℝ`/`ℂ` imports, `0` `Matrix`, `0` `ModuleCat`, `0` `classical`) in `QOU/MassTheory/FeynmanHistoryVsSpectralCollapse.lean`: `h2_folded_history_eq_spectral_eigenvalues`, `h2FoldedCoeffs_first_jet_truncation`, `h3_folded_history_eq_two_row_sector_trace`, `jucys_murphy_h3_simultaneous_diagonal`, `h3_noncommuting_generators_no_common_1d_eigenbasis`, bundled package `feynman_history_vs_spectral_collapse_package`, and rational witness `feynman_history_vs_spectral_collapse_rat_witness`.",
    },
  ],
});
