import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mtower-pairing-telescope",
  title: "Telescoping, piece locality and the sign of the slot ratios",
  lean: { ref: "qou:QOU.MTowerF3e.MarkovTower.Z_eq", validation: "validated" },
  uses: ["def:mtower-slot-ratio"],
  tags: ["mass-tower", "markov-trace"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "F9 (epic qou-mfx2, PR #10489); owner 2026-11-30 \"make sure written up in apper what is proeved/conjecrueded\"; claim table `computations/probes/mtower/f9_claim_table.md`. Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound. Items (1)–(3): `QOU/MassTheory/MTower/Links12.lean` (`telescope_prod`, `Z_eq`, `inv_ratio_cos_sq`, `ratio_mul`, `Z_mul`, `ratio_gluing`). Item (4): `QOU/Transcendental/QCalculus/BraidKnot/TowerRatioSign.lean` (`one_le_ratio`, `binding_nonpos`), stated for orthogonal projections on an inner-product space." },
  ],
});
