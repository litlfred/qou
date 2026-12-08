import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the muon row of the accuracy scorecard (owner, 2026-12-04, card "Relabel
 * both": the muon row links to the lepton relation; the proton Borromean assembly is the q0
 * calibration). Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:muon-lepton-relation",
  title: "Lepton relation for the muon mass",
  lean: { ref: "qou:QOU.MassTheory.MuonRelation.MuonLeptonRelation" },
  tags: ["muon-mass"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-sd9s: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
