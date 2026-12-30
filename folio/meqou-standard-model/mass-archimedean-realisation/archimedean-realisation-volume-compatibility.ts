import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **VACUOUS-LEAN; UNFORMALIZED.** Lean carrier has free τ∞, R_top, V_hyp and an `instance` on ℝ with id. μ(β) and R_top are not constructed. For non-hyperbolic closures it forces Li₂(−V₀(β)) = 0. The 4₁ step Vol = 2D(e^{iπ/3}) is a theorem (Milnor). Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
  ],
  label: "conj:archimedean-realisation-volume-compatibility",
  title:
    "Compatibility of the local archimedean realisation $\\tau_\\infty$ with the global realization $\\mathcal{R}_{\\mathrm{top}}$ on QOU volume classes",
  lean: {
    ref: "qou:QOU.Archimedean.RealisationVolumeCompatibility.realisation_volume_compatibility"
  },
  tags: [
    "archimedean-realisation",
    "habiro-ring",
    "hyperbolic-volume",
    "volume-conjecture",
    "tau-infty",
  ],
  uses: [
    "meqou-foundations:rem:generating-functions-solve-reeb-flow",
    "meqou-foundations:def:q-dilogarithm",
    "meqou-geometry-and-mass:prop:thurston-volume-additivity",
    "def:archimedean-realization-functor",
    "meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class",
  ],
  cites: ["kashaev1997", "murakami-murakami2001"],
});
