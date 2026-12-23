import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mtower-markov-moves",
  title: "Markov moves on the slot ratios, the two-slot cumulant and the Ursell regrouping",
  lean: { ref: "qou:QOU.MassTheory.Backing.MtowerMarkovMoves.mtower_markov_moves", validation: "validated" },
  uses: ["thm:markov-moves-trace-identities", "def:mtower-slot-ratio"],
  tags: ["mass-tower", "markov-trace"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "F9 (epic qou-mfx2, PR #10489); owner 2026-11-30 \"make sure written up in apper what is proeved/conjecrueded\"; claim table `computations/probes/mtower/f9_claim_table.md`. Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound. (1): `QOU/MassTheory/MTower/MarkovRatio.lean` (`ratio_pos`, `ratio_neg`, `ratio_pos_eq_massE`, `ratio_dual`, `symm_invariant`). (2): `QOU/MassTheory/MTower/CumulantH3.lean` (`markovWeights_two_slot_factor`). (3): `QCalculus/BraidKnot/TowerUrsellConnected.lean` (`pairSum_regroup`, `towerConn_cons_one`, `binding_vacuum_blind`) and `QOU/MassTheory/MTower/MassTowerExact.lean` (`ursell_pair_coefficient_one`, `ursell_identity_slot`). The appended-ratio derivation and the statement that the earlier ratios are unchanged are proved in prose in prf:mtower-markov-moves (premises stated there); the Lean covers the closed forms only. Exact check: `f6_markov_invariant_rk_probe.out.txt`. The refutations after the statement are numerical counterexamples: `f6_markov_invariant_rk_probe.out.txt`, `f6b_spectral_slot_probe.out.txt`, `f3_presentation_invariance_probe.out.txt`." },
  ],
});
