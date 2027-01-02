import { definition } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default definition({
  label: "def:proton-borromean-assembly",
  renamedFrom: ["conj:proton-borromean-assembly"],
  title: "Proton Borromean mass assembly",
  defines: ["proton-borromean-assembly"],
  tracking: ["qou-w9n2"],
  lean: { ref: "qou:QOU.AppendixQValues.ProtonBorromeanAssembly" },
  tags: ["proton-mass", "muon-mass"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Relabelled under the owner's rule of 2027-01-01 (card tap, option \"A Yes, one rule (Recommended)\"; docs/coordination/owner-rulings.md), applied here by the owner's card tap 17:48:30Z 2027-01-01, option \"Yes, sort all three\" (thread \"Derive the missing strong binding\"). Kind conjecture -> definition (a choice). The assembly law is the q0 calibration; it is chosen, not derived, and stays load-bearing. No number changed." },
        {
      kind: "note",
      date: "2026-12-30",
      body: "Vol 2/3 Koszul consolidation (#21842 blueprint): added coupled (V, W) Koszul augmentation reading linking (1 - q^-1)^2 and -12 to QOU.GrobnerShirshov.GSConfinementKoszulUnification (#21842) and #21783/#21791 while preserving calibration/hypothesis status honestly (fake_retirements = 0).",
    },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"The muon row tests the [lepton relation](#conj:muon-lepton-relation).\" The lepton relation, the next block, already links back to the proton calibration." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"(owner, 2026-12-04)\" on the $q_0$ calibration." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`proton_mass_substrate_identity`) | Lean: class `ProtonBorromeanAssembly` in [`ProtonBorromeanAssembly.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/ProtonBorromeanAssembly.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-w9n2: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
