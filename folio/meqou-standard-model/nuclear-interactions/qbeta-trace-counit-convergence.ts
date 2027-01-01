import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:qbeta-trace-counit-convergence",
  tracking: ["qou-cj06", "qou-qynz"],
  lean: {
    ref: "qou:QOU.Interactions.QBetaConvergence.QBetaTraceCounitConvergence",
    validation: "not_checked",
  },
  title:
    "Trace–counit convergence of the $\\mathfrak{Q}_\\beta$ mass difference",
  uses: [
    "prop:qbeta-counit-closed-form",
  ],
  tags: [
    "beta-decay",
    "q-value",
    "frobenius-counit",
    "markov-trace",
    "per-braid-mass-tower",
    "conjecture",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Restated on the full-twist nucleon difference (owner card 2026-12-22 15:05Z 'Restate on the full twist'; bean qou-hpwf). Counit side m_e(q+1)P12(q)/(4q^8) = 1.4285 MeV at q0; tower-summed trace side 0.9386 MeV (E0 tower 4.22748335563, gg-hadron-datum-table.witness.json), about 52% apart. The short-model statement and its +0.17% agreement are in fsh-guts at retired-blocks/delta-short-model-consumers-2026-12-22/. The November VACUOUS-LEAN finding still applies: traceMassDiff is a free field. The sign finding no longer applies: the new right side is positive at q0." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: VACUOUS-LEAN + SIGN. `traceMassDiff` is a free field. The right side m_e(q+1)(q²−2q−1)/(2q³) is negative for 1 < q < 1+√2; at q₀ = 1.10998 it is −0.78364 MeV (mpmath, 30 digits). So the identity forces 𝔪(n) < 𝔪(p) + m_e; it matches Q_β only in absolute value.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
  ],
});
