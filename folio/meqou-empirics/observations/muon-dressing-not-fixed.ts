import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:muon-dressing-not-fixed",
  title: "What the dressing of the muon leaves open",
  lean: { ref: "qou:QOU.MassTheory.MuonDressingRows.dressing_not_fixed" },
  uses: [
    "meqou-foundations:def:quantum-plane-covariant-action",
  ],
  proofs: ["prf:muon-dressing-not-fixed"],
  tags: ["muon-mass", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 19:27Z, \"Keep Selected, open a PR\". Items 1 to 5 are the five conjuncts of `dressing_not_fixed` in `QOU/MassTheory/MuonDressingRows.lean`, from `row_V`, `rows_VW`, `exists_dressings`, `exists_counts`, `loop_dressed_neg` and `QuantumPlane.exists_cutoff`. The Lean letters of item 5 are `gen q 0` = u and `gen q 1` = v. Compiled on Lean 4.35, sorry-free, axioms propext, Classical.choice, Quot.sound. No measured value enters. Bean qou-sd9s." },
  ],
});
