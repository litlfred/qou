import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the conditional "H Lamb shift, derived chain" row of the accuracy scorecard
 * (owner card 2026-12-27 16:22Z, "Full math PR"). Axiomatised as a content-bearing Lean class
 * with no instance.
 */
export default conjecture({
  label: "conj:lamb-self-energy-real-state",
  title: "The Lamb self-energy term from real states",
  lean: { ref: "qou:QOU.StandardModel.LambSelfEnergyRealState.RealStateCutMoment" },
  cites: ["eides-grotch-shelyuto2001-light-hydrogenlike", "codata2022", "bethe1947"],
  computation: {
    script: "computations/standard_model/lamb_derived_chain_probe.py",
    witness: "computations/standard_model/lamb-derived-chain.witness.json",
    engine: "python+mpmath",
    status: "verified",
  },
  tags: ["lamb-shift", "hydrogen", "radiative-shifts", "real-states"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Tracked by bean qou-l5re: what proves, refutes or supersedes this conjecture. Numerical support: computations/probes/lamb_selfenergy_a50_realstate/ (preregistered; 2.5e-22).",
    },
  ],
});
