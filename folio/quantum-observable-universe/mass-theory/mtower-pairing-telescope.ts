import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mtower-pairing-telescope",
  title: "Telescoping, piece locality and the sign of the slot ratios",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.MtowerPairingTelescope.mtower_pairing_telescope",
    validation: "not_checked",
  },
  uses: ["def:mtower-slot-ratio"],
  tags: ["mass-tower", "markov-trace"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 2): item 3 needs the trace form nondegenerate on every S_k (for E_k b = tau(b)1 below the cut and E_k E_m = E_k); now stated. New Lean bundle QOU.MassTheory.Backing.MtowerPairingTelescope.mtower_pairing_telescope proves items 1-4 (item 3 via Links12.ratio_mul and Z_mul) and is the lean.ref.",
    },
    { kind: "status", date: "2026-11-30", body: "F9 (epic qou-mfx2, PR #10489); owner 2026-11-30 \"make sure written up in apper what is proeved/conjecrueded\"; claim table `computations/probes/mtower/f9_claim_table.md`. Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound. Items (1)–(3): `QOU/MassTheory/MTower/Links12.lean` (`telescope_prod`, `Z_eq`, `inv_ratio_cos_sq`, `ratio_mul`, `Z_mul`, `ratio_gluing`). Item (4): `QOU/Transcendental/QCalculus/BraidKnot/TowerRatioSign.lean` (`one_le_ratio`, `binding_nonpos`), stated for orthogonal projections on an inner-product space." },
  ],
});
