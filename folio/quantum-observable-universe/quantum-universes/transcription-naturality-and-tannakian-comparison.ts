import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transcription-naturality-tannakian-comparison",
  title: "Transcription naturality and Tannakian comparison",
  tags: ["category-theory", "quantum", "tannaka-krein"],
  lean: {
    ref: "qou:QOU.Core.FunctorialModels.transcription_naturality_items",
    validation: "leanok",
  },
  uses: ["prop:closed-diagram-observer-independence", "def:quantum-universe", "def:quantum-universe-model", "def:tannaka-dual"],
  cites: ["lawvere1963", "ulbrich1990", "deligne1990", "lusztig1993"],
  proofs: ["prf:transcription-naturality-tannakian-comparison"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "Lean: transcription_naturality_items (CompactQuantumMetrics/TranscriptionNaturalityItems.lean) states all four items for a QUModel, whose integral is normalised (∫1 is a unit). Only the comparison map of item 2 uses the integral, through ev = ∫∘μ, and it does not use the normalisation. Lean writes M as a linear map of R²; its image under φ is characterised by g(φ∘p) = φ∘f(p). The descent to the coend is the universal property of the wedge proved there. \"Polynomial rational observables\" are polynomials with integer coefficients in elements of R." },
    {
      kind: "status",
      date: "2026-12-01",
      body: "Proved over arbitrary `[CommRing R]` (`0 sorry`, `0` Real/Complex imports) in `QOU/Core/FunctorialQOUModelsAndNaturality.lean`: `ObservableQuotient.observableQuotient_factorization`, `symmetric_braided_fibre_forces_involutive_braiding`, `tannakianEndComparison`, `matrixCoeffMap_dinatural` (`ulbrich1990`, `deligne1990`), `monoidalAut_app_unit_eq_id`, `preserves_altVolume2_iff_det_eq_one`, `baseChange_preserves_altVolume2`, and `tannakian_gauge_and_baseChange_naturality`.",
    },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/transcription-naturality-and-tannakian-comparison-0.svg", blockIndex: 0, hash: "109bca58f1b0" },
  ],

});
