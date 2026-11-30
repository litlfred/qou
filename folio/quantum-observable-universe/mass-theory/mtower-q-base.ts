import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mtower-q-base",
  title: "The $q$-base expansion of $\\mathrm{Li}_2^q$, the radial weights and the convention-D Markov parameter",
  lean: { ref: "qou:QOU.BraidKnot.QDilogCoeffHasSum.hasSum_coeff", validation: "validated" },
  uses: ["cor:quantum-dilogarithm", "prop:mass-endomorphism-tower"],
  tags: ["mass-tower", "markov-trace"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "F9 (epic qou-mfx2, PR #10489); owner 2026-11-30 \"make sure written up in apper what is proeved/conjecrueded\"; claim table `computations/probes/mtower/f9_claim_table.md`. Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound. (1): `QCalculus/BraidKnot/QDilogCoeffHasSum.lean` (`hasSum_coeff`). (2), (3): `QCalculus/BraidKnot/MTowerPrefactor.lean` (`radial_weights_hasSum`, `markov_param_convD`), new in F9. The product form of $-\\mathrm{Li}_2^q(-x)$ needs the two sums interchanged; that step is checked numerically (`computations/_li_2_q_util.py`), not in Lean." },
  ],
});
