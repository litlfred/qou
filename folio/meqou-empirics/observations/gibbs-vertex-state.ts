import { definition } from "../../schema/builders";

/**
 * Two choices of the model behind the vertex-factor comparison columns: the vertex state is the Gibbs state of the
 * pivotal element K, and the weak vertex sits on two doublet legs (owner, 2026-12-06). Lean class with no instance;
 * the identities around it are proved in QOU/Nuclear/GibbsVertexState.lean. Never a derived row.
 */
export default definition({
  label: "def:gibbs-vertex-state",
  renamedFrom: ["conj:gibbs-vertex-state"],
  title: "The vertex state is the Gibbs state of $K$, and the weak vertex sits on two doublet legs",
  lean: { ref: "qou:QOU.Nuclear.GibbsVertexState.VertexOnExtremalLegs" },
  tags: ["beta-decay", "neutron-mass", "gibbs"],
  cites: ["carey-rennie-tong2008"],
  tracking: ["qou-gvs1"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 09:58:00Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMJp6JHeuBVshZ4dqPV1qFFy), option \"Yes, all nine pages\". Kind conjecture -> definition that records two choices of the model. No accuracy row rests on it. Bean qou-gvs1. The former text is in the Recycle Bin (fsh-guts/retired-blocks/one-rule-2027-01-02-observations-spectra/)." },
    { kind: "note", date: "2026-12-23", body: "The Haar weights are proved, no longer cited: `QOU.AlgebraicSubstrate.OqSU2.haar_weights` and `leftInvariant_weights` (CompactQuantumMetrics/OqSU2HaarSpinHalf.lean), for every left-invariant functional over a commutative ring." },
    { kind: "status", date: "2026-12-23", body: "The bar-even correction is exact: $4[3] = 3[2]^2 + h^2$ and $h/[2] = \\tanh\\ln q$. Lean: `singletCorrection_exact` in `QOU/Core/ExactJetRemainders.lean`, over a commutative ring and cleared of denominators." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"The Lean class `FlatDoubletPremise` carries this input (no instance); it forces fibre dimension two.\"" },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"Proved identities: `QOU/Nuclear/GibbsVertexState.lean`. Audit: `docs/audits/2026-12-06-gibbs-state-as-vertex-state.md`.\"" },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): Symmetric-block variant: Lean class `SymmetricBlockVertex`, no instance." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): Lean `charged_pair_extremal` (charged pairs are both-up and both-down)." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): Lean `haar_eq_gibbs` (Haar state equals the Gibbs state, given $h(b^*b)(1+Q^2)=1$)." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"The conjecture is the Lean class `VertexOnExtremalLegs` (and, for the two-leg premise, `TwoDoubletLegs`); neither has an instance.\"" },
  ],
});
