import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:bond-uses-one-fundamental-port",
  title: "Backup (retired 2026-12-04): W6, a nuclear bond uses one fundamental port",
  lean: { ref: "qou:QOU.Nuclear.BondFundamentalPortConjecture.BondUsesOneFundamentalPort" },
  tags: ["nuclear-binding"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-rdid: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
