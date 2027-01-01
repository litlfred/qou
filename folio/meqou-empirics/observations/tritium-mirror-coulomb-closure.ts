import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:tritium-mirror-coulomb-closure",
  title: "Strong charge symmetry $\\chi_{pp} = \\chi_{nn}$ on the three-nucleon triangle",
  lean: { ref: "qou:QOU.Nuclear.NineStrandConditionalDischarge.StrongChargeSymmetryK3" },
  tags: ["beta-decay", "tritium", "mirror-nuclei"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"(owner card 2026-12-04)\" after \"restates the neutron row\"." },
    { kind: "status", date: "2026-12-13", body: "Owner card 2026-12-13 (13:03Z) \"Relabel (Recommended)\": chi_pp = chi_nn is proved for pair readouts (instance `strongChargeSymmetryK3_pairReadout`, `QOU/Nuclear/StrongChargeSymmetryK3FromWeightMirror.lean`); what remains is the readout identification." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Former class TritiumMirrorCoulombClosure named Delta E_C = E_C(3He) - E_C(3H) and held by construction." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`qValueTritium_eq_kinematic`) | (`tritium_closure_iff_strong_equal`) | (`fifteen_strand_tritium_qbeta_reduction`) | Lean: class `StrongChargeSymmetryK3` in [`NineStrandConditionalDischarge.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/NineStrandConditionalDischarge.lean); identities in [`BetaDecayConjectureAudit.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/BetaDecayConjectureAudit.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-af5p: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
