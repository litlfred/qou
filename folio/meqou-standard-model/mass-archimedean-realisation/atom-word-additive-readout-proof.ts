import { proof } from "../../schema/builders";

export default proof({
  label: "prf:atom-word-additive-readout",
  of: "prop:atom-word-additive-readout",
  title: "Proof that additive readouts of the atom word carry no surface, Coulomb or shell term",
  uses: ["prop:atom-word-additive-readout", "prop:mass-categorical-descent"],
  cites: [],
  lean: { ref: "qou:QOU.Nuclear.AtomWordAdditiveReadout.atom_word_readout_every_item" },
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Lean: QOU/Nuclear/AtomWordAdditiveReadout.lean. Item 1 AdditiveReadout.atom, AdditiveReadout.atom_of_kinds; item 2 symmetric_atom_quadratic, IntQuadratic.diag; item 3 quadratic_ne_two_thirds, no_surface, no_surface_eq_zero; item 4 quadratic_ne_coulomb, no_coulomb; item 5 IntQuadratic.second_difference, filled_second_difference, no_shell; item 6 cube_bonds. Ring-first, no division; axioms propext, Classical.choice, Quot.sound." },
  ],
});
