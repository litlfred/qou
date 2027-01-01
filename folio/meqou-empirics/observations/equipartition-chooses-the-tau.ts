import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:equipartition-chooses-the-tau",
  title: "Equipartition chooses the tau",
  lean: { ref: "qou:QOU.MassTheory.LeptonReading.equipartition_is_a_choice" },
  uses: [
    "meqou-foundations:def:quantum-planck-constant",
    "meqou-geometry-and-mass:def:mass-identity",
  ],
  proofs: ["prf:equipartition-chooses-the-tau"],
  tags: ["koide", "tau-lepton", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 18:04Z, \"Split it and open the PR\". Items 1 to 3 are the three conjuncts of `equipartition_is_a_choice` in `QOU/MassTheory/LeptonEquipartitionIsAChoice.lean` (from `premises_and_balance_iff`, `three_mul_add_lt`, `leptonMass_succ_lt`, `not_koideBalance_ringMass`): compiled on Lean 4.35, sorry-free, axioms propext, Classical.choice, Quot.sound. No measured value enters. Bean qou-kbeq." },
  ],
});
