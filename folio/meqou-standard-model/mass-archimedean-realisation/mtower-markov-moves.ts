import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mtower-markov-moves",
  title: "Markov moves on the slot ratios, the two-slot cumulant and the Ursell regrouping",
  lean: { ref: "qou:QOU.MassTheory.Backing.MtowerMarkovMoves.mtower_markov_moves", validation: "validated" },
  uses: ["meqou-foundations:thm:markov-moves-trace-identities", "def:mtower-slot-ratio"],
  tags: ["mass-tower", "markov-trace"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "F9 (epic qou-mfx2, PR #10489); owner 2026-11-30 \"make sure written up in apper what is proeved/conjecrueded\"; claim table `computations/probes/mtower/f9_claim_table.md`. Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound. (1): `QOU/MassTheory/MTower/MarkovRatio.lean` (`ratio_pos`, `ratio_neg`, `ratio_pos_eq_massE`, `ratio_dual`, `symm_invariant`). (2): `QOU/MassTheory/MTower/CumulantH3.lean` (`markovWeights_two_slot_factor`). (3): `QCalculus/BraidKnot/TowerUrsellConnected.lean` (`pairSum_regroup`, `towerConn_cons_one`, `binding_vacuum_blind`) and `QOU/MassTheory/MTower/MassTowerExact.lean` (`ursell_pair_coefficient_one`, `ursell_identity_slot`). The appended-ratio derivation and the statement that the earlier ratios are unchanged are proved in prose in prf:mtower-markov-moves (premises stated there); the Lean covers the closed forms only. Exact check: `f6_markov_invariant_rk_probe.out.txt`. The refutations after the statement are numerical counterexamples: `f6_markov_invariant_rk_probe.out.txt`, `f6b_spectral_slot_probe.out.txt`, `f3_presentation_invariance_probe.out.txt`." },
    { kind: "status", date: "2026-12-26", body: "fix7 j1 (review y1 FAIL). (a) The Ursell conjuncts of mtower_markov_moves now quantify over every commutative ring R (Type u), matching item 3's 'a list in a commutative ring'; discharged by the generic ursell_regrouping. (b) New lemmas qInt4_pos / isUnit_qInt4: for q > 0, [4]_q = q^3 + q + q^-1 + q^-3 > 0, hence a unit; the IsUnit (qInt4 q) hypothesis is dropped from convD_closed_forms and from the bundle, so the duality R+/[4] = (R-/[4])^-1 and the g-symmetry are unconditional, as stated. Bundle name unchanged, so lean.ref is unchanged. Axioms propext/Classical.choice/Quot.sound." },
    { kind: "note", date: "2026-12-26", body: "Retired from the statement of item 1 (fix7 j1; not carried by the Lean): the aside after 'R_+ equals the framing-corrected form [4]_q/q^3 of the electron' read verbatim '(its mass, measured relative to the vacuum loop, is $[4]_q/(q^3[2]^2)$)'." },
  ],
});
