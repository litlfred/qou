import { conjecture } from "../../schema/builders";

/**
 * The reading behind the neutron rows of the accuracy scorecard (owner card 2026-12-14
 * "Add both, list them on the rows"). Axiomatised as a content-bearing Lean class with no
 * instance for the nucleon sectors.
 */
export default conjecture({
  label: "conj:weak-amplitude-weight-trace",
  title: "The weak amplitude is the weight-trace functional on the selected $V^3$ elements",
  lean: { ref: "qou:QOU.Nuclear.WeakAmplitude.WeakAmplitudeIsWeightTrace" },
  tags: ["beta-decay"],
  uses: [
    "def:decay-functional-weight-trace",
    "def:nucleon-elements-gamma-gamma-base",
    "def:sector-labelled-mass",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "Tracked by beans qou-8ont and qou-tcnr: what proves, refutes or supersedes this conjecture. Audit docs/audits/2026-12-07-weak-amplitude-reading-conjecture.md.",
    },
  ],
});
