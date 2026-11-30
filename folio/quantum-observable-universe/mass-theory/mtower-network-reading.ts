import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mtower-network-reading",
  title: "The slot ratios as an electrical network",
  interprets: "prop:mtower-pairing-telescope",
  lean: { ref: "qou:QOU.MTower.F8.star_defect_eq_mesh", validation: "validated" },
  uses: ["prop:mtower-pairing-telescope", "rem:colour-tower-ladder"],
  tags: ["mass-tower", "electrical-network", "kron-reduction"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "F9 (epic qou-mfx2, PR #10489). The Kron identity is proved in `QOU/MassTheory/MTower/BratteliKron.lean` (`star_double_sum`, `star_defect_eq_mesh`, `mesh_eq_starMesh`, `slot3_defect` for the nucleon slot k = 3, `bond_defect`, `unknot_dtn`, `chain_rank_one`; front F8, owner card \"Chain + C1 Lean (Recommended)\"); the unknot fixed point in `MathlibExt/Electrical/LadderContinuedFraction.lean` (`q_fixed_point`). Kron-only ratio not conjugation-invariant: F8 K, refuted-(a) numerically. Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound. The ⁴He numbers use the single-crossing bond letters, which the 2026-11-21 ruling supersedes; owner 2026-11-30 (F11 card 4) \"Label as diagnostic (Recommended)\"." },
  ],
});
