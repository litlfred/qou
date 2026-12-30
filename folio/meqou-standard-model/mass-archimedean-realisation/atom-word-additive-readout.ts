import { proposition } from "../../schema/builders";

/**
 * Additive readouts of the atom trace are quadratic in (Z, N) when the bonds
 * are fixed by data that treat like nucleons alike, so they carry no surface,
 * Coulomb or shell term (bean qou-sfbd).
 */
export default proposition({
  label: "prop:atom-word-additive-readout",
  title: "Additive readouts of the atom word carry no surface, Coulomb or shell term",
  proofs: ["prf:atom-word-additive-readout"],
  tags: ["mass", "binding", "trace", "liquid-drop", "surface-term", "shell-term"],
  lean: { ref: "qou:QOU.Nuclear.AtomWordAdditiveReadout.atom_word_readout_every_item" },
  uses: ["prop:mass-categorical-descent"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.AtomWordAdditiveReadout.atom_word_readout_every_item (QOU/Nuclear/AtomWordEveryItem.lean); before, it named no_surface only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    { kind: "status", date: "2026-12-27", body: "(Superseded 2026-12-28.) Owner card 2026-12-27 16:02:56Z (cmsg_01H9cBvdoT3vcjHkS7QAyTqgJ6A7oyckbAu6rEm4zMN9Po), option \"Open it, merge when checks pass\" on \"Add the atom-word readout result to the paper?\". Bean qou-sfbd, answering the owner's question of 2026-12-15 \"what to do about tension?\". Lean: QOU/Nuclear/AtomWordAdditiveReadout.lean (AdditiveReadout.atom, AdditiveReadout.atom_of_kinds, symmetric_atom_quadratic, no_surface, no_surface_eq_zero, no_coulomb, IntQuadratic.second_difference, filled_second_difference, no_shell, cube_bonds), over commutative rings, no division; axioms propext, Classical.choice, Quot.sound. The positions of a neighbour graph, the length in the Coulomb weight and the level scale omega are not derived here; the bean stays open on them." },
  ],
});
