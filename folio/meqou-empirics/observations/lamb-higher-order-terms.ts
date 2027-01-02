import { remark } from "../../schema/builders";

/**
 * Cited coefficients behind the conditional "H Lamb shift, all orders" row of the accuracy scorecard
 * (owner card 2026-12-27 16:51Z, "A. Full math PR"). Axiomatised as two content-bearing Lean
 * classes with no instance.
 */
export default remark({
  label: "rem:lamb-higher-order-terms",
  renamedFrom: ["conj:lamb-higher-order-terms"],
  title: "The higher-order terms of the hydrogen Lamb shift",
  uses: ["conj:lamb-self-energy-real-state"],
  lean: { ref: "qou:QOU.StandardModel.LambHigherOrderTerms.CitedClosedFormCoefficients" },
  cites: ["codata2010", "codata2022"],
  computation: {
    script: "computations/standard_model/lamb_higher_order_terms_probe.py",
    witness: "computations/standard_model/lamb-higher-order-terms.witness.json",
    engine: "python",
    status: "verified",
  },
  tags: ["lamb-shift", "hydrogen", "radiative-shifts", "recoil", "finite-size"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 09:58:00Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMJp6JHeuBVshZ4dqPV1qFFy), option \"Yes, all nine pages\". Kind conjecture -> remark with citations: the page lists published coefficients and derives none. The all-orders accuracy row stays Conditional, on conj:lamb-self-energy-real-state, and its number does not change. Bean qou-lh8o. The former text is in the Recycle Bin (fsh-guts/retired-blocks/one-rule-2027-01-02-observations-spectra/)." },
    {
      kind: "status",
      date: "2026-12-27",
      body: "Tracked by bean qou-lh8o. Second Lean class: QOU.StandardModel.LambHigherOrderTerms.TabulatedLambCoefficients (same file).",
    },
  ],
});
