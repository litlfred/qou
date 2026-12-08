import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:baryon-number-superselection",
  title: "Baryon number modulo three and the proton ground state",
  lean: { ref: "qou:QOU.StandardModel.BaryonSector.BaryonNumberModSuperselection" },
  tags: ["proton-decay"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-gn6z: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
