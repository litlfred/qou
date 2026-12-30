import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fano-symmetries-lift-to-octonions",
  title: "Every symmetry of the Fano plane lifts to the octonions with signs, but the group does not lift",
  lean: {
    ref: "qou:QOU.EightfoldWay.FanoOctonionLift.fano_symmetries_lift",
  },
  uses: ["def:octonion-algebra"],
  cites: ["baez2002"],
  tags: ["octonion", "fano-plane", "G2", "color", "eightfold"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-tnpg. lean.ref now names one theorem that states every item; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-27", body: "Issue #20709, bean qou-fnlf. Modules QOU.EightfoldWay.FanoSignedLifts (signs and symmetries) and QOU.EightfoldWay.FanoOctonionLift (the algebra over a commutative ring). The set-up: toOct_omul, toOct_unit, unit_omul, pt_line. Item 1: exists_isSign, exists_octLift, act_omul, act_one, act_bijective, isSign_iff, card_symm, card_signs, card_lifts, isSign_of_multiplicative. Item 2: quarter_sum. Item 3: no_section, with act_comp for the rule of composition. Item 4: card_stab, eq_refl_of_fix_lines, card_lines_off, exists_symm_of_det, stab_transitive, stab_transitive_lines. That G2 is the automorphism group over the reals is cited. The last paragraph (no copy of PSL(2,7) in the group of order 1344) follows from item 3 and the simplicity of PSL(2,7) and is not in Lean. Sorry-free." },
  ],
});
