import { proof } from "../../schema/builders";

export default proof({
  label: "prf:per-nucleon-shift-additive-linearity",
  title: "Proof of the per-nucleon additivity of the pole order",
  uses: ["prop:per-nucleon-shift-additive-linearity"],
  cites: ["jones1987"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: v_tr_atomWord, v_tr_atomWord_canonical, v_tr_atomWord_canonical_succ_left, _succ_right, protonPoly_conventionD, neutronPoly_conventionD, bond_nn_conventionD, bond_pn_conventionD. Former wording: (Lean `AtomTraceFactorisation.tr_atomWord`)." },
  ],
});
