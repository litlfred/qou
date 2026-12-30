import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:no-crossing-graded-mass",
  title: "Crossings do not multiply the mass",
  tags: ["mass", "crossing-expansion", "markov-trace", "classical-limit"],
  uses: [
    "meqou-geometry-and-mass:def:mass-identity",
    "meqou-geometry-and-mass:prop:log-mass-slope-not-volume",
  ],
  lean: { ref: "qou:QOU.Torsion.CrossingGradedMass.no_crossing_graded_mass_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Torsion.CrossingGradedMass.no_crossing_graded_mass_every_item (BraidKnotOctonion/CrossingGradedMassEveryItem.lean); before, it named massClass_ne_exponential only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    {
      kind: "note",
      date: "2026-12-27",
      body: "(Superseded 2026-12-28.) Refutes the former conj:crossing-graded-mass-expansion (its exponential law) and conj:lifted-crossing-locality in the crossing-change reading. BraidKnotOctonion/CrossingGradedMass.lean: top_coeff_eq_zero (part 1), massClass_ne_exponential (part 2, from product_form), hopf_not_local (part 3). At q = 1 the shape parameter of the Descartes curve is i and its Bloch-Wigner value is Catalan's constant (bean qou-s39m), so the hypothesis D(1) != 0 holds. Literature: parts 1 and 2 are elementary (evaluation at q = 1); part 3 is a computation in H_2.",
    },
  ],
});
