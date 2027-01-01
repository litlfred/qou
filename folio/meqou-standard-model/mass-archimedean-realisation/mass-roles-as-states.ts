import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mass-roles-as-states",
  title: "Which state each role uses: binding cost, colour slot and Koide balance",
  interprets: "prop:mass-states-classification",
  uses: ["prop:mass-states-classification", "def:mass-tower-su-q2-valued", "def:mass-tower-colour-fidelity", "meqou-foundations:prop:transcription-fibre-rank-two"],
  tags: ["mass-tower", "quantum-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "F12l (epic qou-mfx2). Rulings used, none new: convention D for mass and binding (2026-08-15); Molien colour weight (2026-09-05, re-affirmed 2026-09-08; bean qou-oots) extended to the slot by the owner on 2026-12-01 (\"Extend Molien to the slot (Recommended)\"; bean qou-uptl closed); vacuum form S. Koide: owner 2026-12-01 \"stay Conditional\"; F3c holds the Koide and Schur–Weyl reading. Koide row from F3c: `QOU/StandardModel/KoideQVersion.lean` (#10623: `koide_untwisted` Q = 2/3 at X = 1; `koide_pivotal` Q(q) = [2]²/(3[2]_{q²}); `koide_molien_at_one` 5/3; `uq_covariant_weight_is_pivotal`, `pivotal_eq_scalar_forces`), `KoideFibreDimension.lean` (#10631: `koide_from_dimension`, `koide_two_thirds_iff`), `OpenStrandTraceUniqueness.lean` (#10601). Lead relay 2026-12-01: the Koide weight is a third role (X = 1). Memo: docs/audits/2026-12-01-tau-tie-breaker-and-koide-bridge.md. Not restated in prose (owner #10637, \"better to not have same text twice -drift\"): pivotal Q(q) = [2]²/(3[2]_{q²}); Molien 5/3 at q = 1; U_q covariance selects the twisted weight." },
    { kind: "status", date: "2026-12-01", body: "Koide bullet synced with `prop:koide-fibre-generation-weight` (Ruling D + Q1-B + Canonical Mathematical Object ruling: post-τ cyclic module trace tr_R vs pre-τ KMS purity Q_piv(q) = 1/(3 Tr(ρ_K²)), `QOU/StandardModel/KoideQVersion.lean`)." },
  ],
});
