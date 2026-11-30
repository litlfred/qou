import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mtower-q-base",
  title: "The $q$-base expansion of $\\mathrm{Li}_2^q$ as a symmetric Jackson integral, the radial weights and the convention-D Markov parameter",
  lean: { ref: "qou:QOU.BraidKnot.QDilogCoeffHasSum.hasSum_coeff", validation: "validated" },
  uses: ["cor:quantum-dilogarithm", "prop:mass-endomorphism-tower"],
  tags: ["mass-tower", "markov-trace"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "F9 (epic qou-mfx2, PR #10489); owner 2026-11-30 \"make sure written up in apper what is proeved/conjecrueded\"; claim table `computations/probes/mtower/f9_claim_table.md`. Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound. (1): `QCalculus/BraidKnot/QDilogCoeffHasSum.lean` (`hasSum_coeff`). (2), (3): `QCalculus/BraidKnot/MTowerPrefactor.lean` (`radial_weights_hasSum`, `markov_param_convD`), new in F9. (4), (5) and the Verma reading: `QOU/MassTheory/MTower/SuqHaar.lean` (`towerSum_symm_qdiff`, `symm_coeff_forced`, `midpoint_weight`, `verma_qdim_hasSum`, `dot_action_fixed_iff`; front F10); uniqueness: `computations/probes/mtower/f11_consistency_audit.lean` (`symJackson_unique`; probe file, front F11, re-verified 2026-11-30 with narrowed imports). Refutations: `haar_coeff`, `plainJackson_term` (F11 probe), `no_qWeyl_of_character` (SuqHaar). Conditional only on the symmetric (bar-invariant) $q$-integer, the corpus convention. The product form of $-\\mathrm{Li}_2^q(-x)$ needs the two sums interchanged; that step is checked numerically (`computations/_li_2_q_util.py`), not in Lean." },
  ],
});
