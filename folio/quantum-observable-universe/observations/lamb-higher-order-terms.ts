import { conjecture } from "../../schema/builders";

/**
 * Hypotheses behind the conditional "H Lamb shift, all orders" row of the accuracy scorecard
 * (owner card 2026-12-27 16:51Z, "A. Full math PR"). Axiomatised as two content-bearing Lean
 * classes with no instance.
 */
export default conjecture({
  label: "conj:lamb-higher-order-terms",
  title: "The higher-order terms of the hydrogen Lamb shift",
  uses: ["conj:lamb-self-energy-real-state"],
  lean: { ref: "qou:QOU.StandardModel.LambHigherOrderTerms.CitedClosedFormCoefficients" },
  cites: ["codata2010", "codata2022"],
  computation: {
    script: "computations/standard_model/lamb_higher_order_terms_probe.py",
    witness: "computations/standard_model/lamb-higher-order-terms.witness.json",
    engine: "python+mpmath",
    status: "verified",
  },
  tags: ["lamb-shift", "hydrogen", "radiative-shifts", "recoil", "finite-size"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Tracked by bean qou-lh8o. Second Lean class: QOU.StandardModel.LambHigherOrderTerms.TabulatedLambCoefficients (same file).",
    },
  ],
});
