import { proposition } from "../../schema/builders";

/**
 * Scope-limited negative: the linking number of a particle's braid closure does
 * not fix the hypercharge sign (charge is not a function of linking; linking is
 * P-type, the open sign is C-type).
 */
export default proposition({
  label: "prop:linking-does-not-fix-charge",
  title: "The linking number does not fix the charge sign",
  uses: ["meqou-standard-model:def:electron-knot", "meqou-foundations:prop:split-bundle-levi-sign-involution"],
  lean: {
    ref: "qou:QOU.EightfoldWay.LinkingDoesNotFixCharge.linking_does_not_fix_charge",
  },
  tags: ["appendix", "standard-model", "chirality", "linking-number"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/eightfold_writhe_gluon_freezeout_probe.py",
    witness:
      "computations/eightfold_way/eightfold-writhe-gluon-freezeout.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Owner card answer 2027-01-02, verbatim option \"B: muon and tau words (Recommended)\": the page uses the same braid words as def:lepton; page and Lean changed together." },
    { kind: "note", date: "2027-01-02", body: "Owner card answer 2027-01-02, verbatim option \"On V, charge kept apart (Recommended)\": the writhe, linking number and winding of a lepton word are counted on V." },
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.EightfoldWay.LinkingDoesNotFixCharge.linking_does_not_fix_charge. Axioms propext, Classical.choice, Quot.sound at most. Issue #21117." },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Sorry-free (`LinkingDoesNotFixCharge.lean`). Scope (a): linking alone " +
        "does not fix the sign; a closure combining linking with the strand " +
        "picture is not excluded. Bean qou-h0zz.",
    },
  ],
});
