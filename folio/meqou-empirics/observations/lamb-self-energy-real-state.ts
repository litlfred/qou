import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the conditional "H Lamb shift, derived chain" row of the accuracy scorecard
 * (owner card 2026-12-27 16:22Z, "Full math PR"). Axiomatised as a content-bearing Lean class
 * with no instance.
 */
export default conjecture({
  label: "conj:lamb-self-energy-real-state",
  title: "The Lamb self-energy term from real states",
  lean: { ref: "qou:QOU.StandardModel.LambSelfEnergyRealState.RealStateCutIdentity" },
  uses: ["thm:lamb-real-state-cut", "prop:lamb-literature-cut-moment"],
  cites: ["eides-grotch-shelyuto2001-light-hydrogenlike", "codata2022", "bethe1947"],
  computation: {
    script: "computations/standard_model/lamb_derived_chain_probe.py",
    witness: "computations/standard_model/lamb-derived-chain.witness.json",
    engine: "python",
    status: "verified",
  },
  tags: ["lamb-shift", "hydrogen", "radiative-shifts", "real-states"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 09:58:00Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMJp6JHeuBVshZ4dqPV1qFFy), option \"Yes, all nine pages\". The mathematical part, g = g_lit, is proved and is now thm:lamb-real-state-cut. What stays a conjecture is the list of physical premises the page already named. No number changes. The former text is in the Recycle Bin (fsh-guts/retired-blocks/one-rule-2027-01-02-observations-spectra/)." },
    {
      kind: "status",
      date: "2026-12-27",
      body: "Tracked by bean qou-l5re: what proves, refutes or supersedes this conjecture. Numerical support: computations/probes/lamb_selfenergy_a50_realstate/ (preregistered; 2.5e-22).",
    },
    {
      kind: "refined-framing",
      date: "2026-12-29",
      body: "Restated on owner card tap 2026-12-29 18:56Z (\"Restate (math PR)\"), PR #21581. The moment of the literature cut is now proved (prop:lamb-literature-cut-moment), so the conjecture narrows from the moment value to the pointwise identity of the two cuts. Lean carrier moved from RealStateCutMoment to RealStateCutIdentity; RealStateCutMoment now follows from it (realStateCutMoment_of_identity). No number changes.",
    },
  ],
});
