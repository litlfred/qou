import { prose } from "../../schema/builders";

export default prose({
  label: "prose:proton-decay-and-rare-fcnc-falsifiers",
  title: "Proton decay windows, baryon-conserving Pati–Salam transitions, and rare FCNC golden modes",
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-26",
      body: "Lean anchors: QOU.StandardModel.ProtonDecayAndSeesawScaleBridge, QOU.StandardModel.F18UVDimensionSixMicroscopicMatchingBridge, and QOU.StandardModel.F9RareFCNCGoldenModesAndGrossmanNirBridge. Witnesses: computations/standard_model/proton-decay-and-seesaw-scale-bridge.witness.json, proton-lifetime-derived-couplings.witness.json, proton-lifetime-unification-scales.witness.json, f18-uv-d6-microscopic-matching.witness.json, and f9-rare-fcnc-golden-modes-and-grossman-nir.witness.json.",
    },
    {
      kind: "note",
      date: "2026-12-26",
      body: "Two-loop running added to the lifetime table, and the statuses changed to match. Owner card 2026-12-26 22:48Z \"Yes, and fix the falsifiers chapter\". Audit docs/audits/2026-12-26-proton-decay-unification-scales.md.",
    },
    {
      kind: "note",
      date: "2026-12-26",
      body: "Leptoquark scale M_4C marked as a fit that conflicts with a gauge SU(4)_C. Owner card 2026-12-26 23:18Z \"Yes, mark it as a fit with a conflict\". Lean: QOU.StandardModel.QouQk25KR14F19ReconciliationBridge, theorem qou_qk25_gauge_patisalam_geometric_mean_contradiction. The earlier text said the rate is separated by more than 256 from current bounds; that factor compares exponents 7 and 6 with each other, and the distance to the bound is the k7_safety_factor pair in f1-f4-f2-f6-custodial-and-sweedler-attack.witness.json.",
    },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21914 (QOU.StandardModel.RareFCNCNa62Belle2AndGIMBridge; witness computations/standard_model/rare-fcnc-na62-belle2-and-gim.witness.json): exact 3-generation GIM & Grossman-Nir bound, NA62 2024 K+ -> pi+ nu nubar 8.369e-11 (-1.54 sigma), KOTO 2024 K_L -> pi0 nu nubar 3.040e-11 (72.4x below bound), Belle II B+ -> K+ nu nubar, and B_s -> mu+ mu-.",
    },
    {
      kind: "status",
      date: "2027-01-02",
      body: "The rare-decay thresholds tested one version of the quark mixing matrix but were worded as a test of the model; the page now gives the range over all 32 versions and says what each result would exclude. Table: computations/standard_model/every-version-quark-seesaw-kaon.witness.json. Note: docs/audits/2027-01-02-every-version-quark-seesaw-kaon.md.",
    },
  ],
});
