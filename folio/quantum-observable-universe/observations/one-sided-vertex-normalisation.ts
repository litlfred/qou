import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the labelled "one-sided weak vertex" comparison columns of the m_n row
 * (owner, 2026-12-06: a Conditional that beats the current values may be used if a framework exists).
 * Content-bearing Lean class with no instance; a comparison arm, never a derived row.
 */
export default conjecture({
  label: "conj:one-sided-vertex-normalisation",
  title: "A one-sided right-handed weight replaces the symmetric average at both weak vertices of $Q_\\beta$",
  lean: { ref: "qou:QOU.Nuclear.OneSidedVertexNormalisation.TwoVertexOneSided" },
  tags: ["beta-decay", "neutron-mass"],
  uses: ["conj:decay-energy-scale"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"is stated in [the Gibbs vertex-state conjecture](#conj:gibbs-vertex-state).\" Reversed: that conjecture now links back here." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"(owner card, 2026-12-07)\" on the label." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): OneSidedVertexNormalised k, TwoVertexOneSided, doppler, ComposedRapidityVertex; NeutronStaticReading.lean: static_factor_bar_invariant, factor_split, factor_bar" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`one_add_oddPart_mul`, `one_add_eq_sq_mul`, sorry-free) | Lean: class `TwoVertexOneSided` in [`OneSidedVertexNormalisation.lean`](../lean/QOU/Nuclear/OneSidedVertexNormalisation.lean). Audit: [`docs/audits/2026-12-06-weak-vertex-factor-on-neutron-q.md`](../../../docs/audits/2026-12-06-weak-vertex-factor-on-neutron-q.md). | (`wAvg_div_wR`) | (`two_vertex_of_perVertex`) | (`gibbs_up_prob`) | (`avg_over_right_mul`) | (`avg_over_right_sq`) | (`velocity_addition`) | (`sq_one_add_eq_compose`, `composed_scale`) | Audit: [`docs/audits/2026-12-06-weak-vertex-factor-on-neutron-q.md`](../../../docs/audits/2026-12-06-weak-vertex-factor-on-neutron-q.md). | Audit: [`docs/audits/2026-12-07-neutron-static-reading.md`](../../../docs/audits/2026-12-07-neutron-static-reading.md). | (`inv_part_ge_one`)" },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-k41e: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
