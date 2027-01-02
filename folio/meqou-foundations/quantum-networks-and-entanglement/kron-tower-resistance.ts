import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kron-tower-resistance",
  lean: { ref: "qou:QOU.QuantumNetworks.kron_tower_resistance_full" },
  title: "Towers of networks: effective resistance along Kron-exact towers, and free and wired limits",
  uses: ["def:electrical-network", "prop:kron-reduction", "prop:kennelly-stellar-exact"],
  cites: ["lyons-peres2016"],
  proofs: ["prf:kron-tower-resistance"],
  tags: ["electrical-network", "kron-reduction", "inverse-system", "dedekind-cut", "dirichlet-principle"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Front F7 (epic qou-mfx2). Lean, sorry-free: `MathlibExt/Electrical/RefinementTower.lean` (`effRes_equiv`, `effRes_refine`, `KronTower`, `KronTower.Exact`, `effRes_tower`), `SeriesSubdivision.lean` (`Level.tower`, `Level.towerExact`), `StellarTower.lean` (`share_le_half`, `fit`, `refine_sidesPos`, `TriLevel.tower`, `TriLevel.towerExact`), `Exhaustion.lean` (`free_step`, `wired_step`, `wired_le_free`, `RF_antitone`, `RW_monotone`, `RW_le_RF_all`, `cutUp_isCut`, `cutDown_isCut`, `wiredLimit_le_freeLimit`), `RealLimits.lean` (`wiredLimit_le_freeLimit_real`), `Harmonic.lean` (`royden_split`, `royden_unique`, `royden_orthogonal`, `dirichlet_principle`, `solutions_affine`). The sibling `kron-tower-resistance.lean` states items 1–4 as one theorem, `QOU.QuantumNetworks.kron_tower_resistance_full`, discharged by these lemmas. Whether the free and wired limits agree is not decided here.",
    },
  ],
});
