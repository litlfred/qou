import { definition } from "../../schema/builders";

/**
 * Hypothesis behind the Conditional heavy-quark and down-sector mass entries of the
 * Standard Model ledger (rows 25 and 26). Owner rule 2026-12-04: every Conditional
 * result names a paper conjecture and a Lean class with no instance.
 */
export default definition({
  label: "def:heavy-quark-yukawa-boundary-locks",
  renamedFrom: ["conj:heavy-quark-yukawa-boundary-locks"],
  title: "Heavy-quark Yukawa boundary locks at the chiral thresholds (a choice of the model)",
  lean: {
    ref: "qou:QOU.StandardModel.QuarkMassConditionalConjectures.HeavyQuarkYukawaBoundaryLocks",
  },
  tracking: ["qou-8jld"],
  uses: [
    "meqou-annexes:prop:heavy-quark-pendleton-ross-georgi-jarlskog",
    "meqou-annexes:rem:heavy-quark-pendleton-ross-georgi-jarlskog-comparison",
    "meqou-foundations:def:aether-parameter",
  ],
  tags: ["standard-model", "quarks", "yukawa-couplings", "georgi-jarlskog"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 19:00:57Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3oSJGZTPeu8Vf5kjgySpuQ), option \"Show the P2 arms, list every rung\", on the card \"The charm-bottom window was picked by its miss; what should the rows do?\" Ruling: a less accurate derived route outranks a fitted one. The window k in [6, 8] (F19) was a selection by miss among the five computed boundary rungs and is no longer used; it is free over a model of S0 to S2 (QOU.StandardModel.CharmBottomWindowOverSMModel.window_free_over_model). The rows read the rung P2 gives (b-tau, Clebsch and charm locks at M_U = Lambda_EWB) and list all five rungs (k = 6, 7, 8, M_R at k_R = 14, M_U); values move (m_c 1.2757 -> 1.3381 GeV at the P2 rung). Old text in fsh-guts/retired-blocks/charm-bottom-window-2027-01-02/ (7f9df749803). Audit docs/audits/2027-01-02-charm-bottom-window.md." },
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 15:11:19Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3T2jVNiqLkqSkdyYFoirAp), option \"Cite the Lean, no number change\", on the card \"Yukawa locks and neutron weak amplitude are proved free; cite the Lean?\". The choice is proved free over a model of S0 to S2: QOU.StandardModel.QuarkLocksAndWeakAmplitudeOverSMModel.texture_free_over_model (the Clebsch on the quark side, QuarkSideLocks, gives another y_mu), boundary_free_over_model (a lock at another rung gives another ratio), with texture_free_at_two and boundary_free_at_two over Q at s = 2. Audit docs/audits/2027-01-02-rows-51-52.md. The rows stay Selected; no number changes." },
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 09:58:10Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM7JzzSiLBbxMncwHE6CeKjZ), option \"Yes, both, one PR each\", applying the one-rule ruling of 2027-01-01. Was conj:heavy-quark-yukawa-boundary-locks. The q-Clebsch value and its sign are already derived from the quantum-trace reading (rem:heavy-quark-q-clebsch-quantum-trace), and the q = 1 consequences are proved (prop:heavy-quark-pendleton-ross-georgi-jarlskog). What is left is chosen: the texture, the three boundaries, and the integers k_R and k (the window is a fit, F19). S0 to S2 carry no Yukawa couplings. So the block is a definition; the quark-mass rows were already Selected. Old text in fsh-guts/retired-blocks/one-rule-2027-01-02-quark-mass/ (fb9b26667c). Bean qou-8jld. No number changes." },
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Stated by owner card 2026-12-18 (\"Fix both\"): the ledger rows 25 and 26 said their quark-mass premises were \"not stated as a conjecture\". Lean: class `HeavyQuarkYukawaBoundaryLocks` with one q-Clebsch `g = -q^{±4}[3]_q` and `c10 = g^2` (aligned with PR 15476, owner card \"Fixes, citations and restatements\"); `heavyQuarkYukawaBoundaryLocks_classical` recovers `HeavyQuarkGeorgiJarlskogBridgeClass` at `g = -3`; consequences `heavyQuarkYukawaBoundaryLocks_consequences`, satisfiability `heavyQuarkYukawaBoundaryLocks_consistent` (no instance).",
    },
  ],
});
