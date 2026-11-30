import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kron-tower-resistance",
  of: "prop:kron-tower-resistance",
  title: "Proof of the network-tower proposition",
  uses: ["prop:kron-tower-resistance", "prop:kron-reduction", "prop:kennelly-stellar-exact"],
  lean: { ref: "qou:MathlibExt.Electrical.KronTower.effRes_tower" },
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "Front F7 (epic qou-mfx2); owner 2026-11-30: \"add proofs yes.\" Lean, sorry-free, by item. Item 1: `lap_equiv`, `liouville_equiv`, `effRes_equiv`, `effRes_refine`, `effRes_tower`; Item 2: `Level.next`, `Level.towerExact`, `wRule_le`, `share_le_half`, `fit`, `child_sides`, `refine_sidesPos`, `TriLevel.towerExact`; Item 3: `free_step`, `wired_step`, `wired_le_free`, `RF_antitone`, `RW_monotone`, `RW_le_RF_all`, `cutUp_isCut`, `cutDown_isCut`, `wiredLimit_le_freeLimit`, `wiredLimit_le_freeLimit_real`; Item 4: `royden_split`, `royden_unique`, `cross_zero`, `royden_orthogonal`, `energy_nonneg`, `dirichlet_principle`, `solutions_affine`, `harmonic_eq_of_boundary`." },
  ],
});
