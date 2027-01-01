import { definition } from "../../schema/builders";

/**
 * Choice behind the muon row of the accuracy scorecard (owner, 2026-12-04, card "Relabel
 * both": the muon row links to the lepton relation; the proton Borromean assembly is the q0
 * calibration). Axiomatised as a content-bearing Lean class with no instance.
 */
export default definition({
  label: "def:muon-lepton-relation",
  renamedFrom: ["conj:muon-lepton-relation"],
  title: "Lepton relation for the muon mass",
  lean: { ref: "qou:QOU.MassTheory.MuonRelation.MuonLeptonRelation" },
  uses: ["prop:muon-law-and-its-unit", "prop:muon-dressing-not-fixed", "prop:muon-word-and-step-independent", "prop:muon-law-form-fixes-letters", "meqou-standard-model:def:standard-model"],
  tags: ["muon-mass", "key-result"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 19:27Z, \"Keep Selected, open a PR\" on \"Choose how the paper treats the muon's mass, now shown not derivable\": the six assumptions are listed. Owner card tap 2027-01-01 20:15Z, \"Yes, add both to PR 22591\": they are grouped into three. The list replaces the sentence \"Three things in the choice are not derived: that a letter can always be added, that the undressed mass is proportional to the volume of the connector, and that the constant of proportionality is $m_e$.\" No predicted value changed. Bean qou-sd9s." },
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition on the owner's card tap of 2027-01-01 17:26Z, \"Split it, mark the row Selected\", under the one-rule relabelling of the same day. The proved part is prop:muon-law-and-its-unit. The Lean class is kept as the formal statement of the choice. No predicted value changed. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-muon-lepton-relation/`. Bean qou-sd9s." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): after \"move the total by $2.4\\times10^{-5}$\": \"([computation of the higher-loop terms](../../../docs/audits/2026-12-06-muon-identity-correction-scope-a-negative.md))\"; after \"so the relation keeps $\\mathrm{Vol}(4_1)$\": \"([computation of the quantum-volume alternative](../../../docs/audits/2026-12-07-muon-relation-quantum-volume.md))\"" },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"(Lean: `two_pin_elimination_div` in [`MuonQuantumVolume.lean`](../../quantum-observable-universe/lean/QOU/MassTheory/MuonQuantumVolume.lean))\"" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `MuonLeptonRelation` in [`MuonLeptonRelation.lean`](../../quantum-observable-universe/lean/QOU/MassTheory/MuonLeptonRelation.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-sd9s: what proves, refutes or supersedes this conjecture.",
    },
    {
      kind: "status",
      date: "2026-12-14",
      body: "Owner card 2026-12-14 19:37Z, \"Label as derived leading order\": Vol(4_1)/hbar_q^2 is the derived leading term of the connector's derivative readout; the exact use at q0 stays a calibration (the truncation). No number moves. Bean qou-sd9s.",
    },
  ],
});
