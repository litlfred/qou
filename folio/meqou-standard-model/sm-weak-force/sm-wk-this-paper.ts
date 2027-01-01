import { prose } from "../../schema/builders";

/** Volume II Standard Model tutorial (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD"); outline summary of free courseware with deep links. */
export default prose({
  label: "prose:sm-wk-this-paper",
  title: "In this paper",
  cites: [],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Vol 2/3 Koszul consolidation (#21842 blueprint): added Koszul-corollary reading linking Higgs residual lift [3]_q^2 - 9 = K_{W,W*}([2]_q + 2)([3]_q + 3) (#21830/#21842) and Bring (V -> W) chart-transition CKM closure (#21851) to QOU.GrobnerShirshov.Vol23KoszulApplicationCorollaries.",
    },
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim option \"Restate both definitions\" on \"Restate the Higgs boson and Higgs field definitions to match the ruling?\"; follows the 13:12:03Z ruling (T(2,8) carries the doublet H, h is its A+ part, 4_1 the mass mechanism). def:higgs-boson is now the bar-even A+ part of the T(2,8) word sigma_0^8; def:higgs-field (label kept) now defines the Higgs mass mechanism, the 4_1 word, with symbol \\mathfrak{K}_H (as in the knot-notation table), so Phi names only the N12 bidoublet. No number changed. Former wording: \"the [Higgs field](#def:higgs-field)\"." },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-10 integration of PR #22002 (QOU.StandardModel.BMesonOscillationsSin2BetaAndPhiSBridge; " +
        "witness b-meson-oscillations-sin2beta-and-phis.witness.json): zero-fit Delta m_(B_d) " +
        "(-0.51 sigma), Delta m_(B_s) (-0.86 sigma, chi_s saturation), golden ratio (-0.44 sigma), " +
        "sin(2 beta) = 0.7193 (-0.01 sigma Belle II), and phi_s = -0.0376 rad (+0.60 sigma LHCb).",
    },
  ],
});
