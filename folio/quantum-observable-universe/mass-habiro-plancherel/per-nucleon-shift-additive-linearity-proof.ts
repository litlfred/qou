import { proof } from "../../schema/builders";

export default proof({
  label: "prf:per-nucleon-shift-additive-linearity",
  title: "Proof of the per-nucleon additivity of the pole order",
  uses: ["prop:per-nucleon-shift-additive-linearity"],
  cites: ["jones1987"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: v_tr_atomWord, v_tr_atomWord_canonical, v_tr_atomWord_canonical_succ_left, _succ_right, protonPoly_conventionD, neutronPoly_conventionD, bond_nn_conventionD, bond_pn_conventionD. Former wording: (Lean `AtomTraceFactorisation.tr_atomWord`)." },
    { kind: "status", date: "2026-12-23", body: "Second law (order 3Z + N - 1 at the roots of u^4 + 1) and the cleared identity added; Lean QOU.MassTheory.AtomTracePoleOrderCleared (atomTrace_cleared, atomNumerator_at_zero, atomNumerator_at_i, atomNumerator_ne_zero). Owner card tap 2026-12-23 07:08:35Z, \"Open the full PR\"; work item qou-p0l3." },
  ],
});
