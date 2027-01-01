import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the Conditional scorecard row `mirror_coulomb_site_sum` (owner tap,
 * 2026-12-05: "Wire as Conditional row"). Axiomatised as a content-bearing Lean class with
 * no instance. Audit: docs/audits/2026-12-05-coulomb-site-sum-heavy-drift.md (PR #11819).
 */
export default conjecture({
  label: "conj:site-packed-charge",
  title: "Nuclear charge sits on packed sites one bond apart",
  lean: { ref: "qou:QOU.Nuclear.CoulombSiteSum.SitePackedCharge" },
  tags: ["coulomb", "nuclear-radius", "mirror-nuclei"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `SitePackedCharge` and theorems `pairProb_mul`, `mirror_disp`, `SitePackedCharge.mirror_eq_diff` in [`CoulombSiteSum.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/CoulombSiteSum.lean). The pair-count identity and the mirror difference are proved; the class has no instance." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-ii93: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
