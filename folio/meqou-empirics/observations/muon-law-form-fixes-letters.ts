import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:muon-law-form-fixes-letters",
  title: "The form of the muon law fixes the letters",
  lean: { ref: "qou:QOU.MassTheory.MuonLetterList.law_form_fixes_letters" },
  uses: ["meqou-foundations:def:quantum-planck-constant"],
  proofs: ["prf:muon-law-form-fixes-letters"],
  tags: ["muon-mass", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 20:15Z, \"Yes, add both to PR 22591\". Items 1 to 5 are the five conjuncts of `law_form_fixes_letters` in `QOU/MassTheory/MuonLetterList.lean`. Compiled on Lean 4.35, sorry-free, axioms propext, Classical.choice, Quot.sound. No measured value enters. Bean qou-sd9s." },
  ],
});
