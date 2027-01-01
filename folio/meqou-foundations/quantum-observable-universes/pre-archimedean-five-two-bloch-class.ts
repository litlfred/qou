import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pre-archimedean-five-two-bloch-class",
  title:
    "The $5_2$ shape gives a class in the Bloch group, and its gluing rows put it there",
  lean: {
    ref: "qou:QOU.Archimedean.FiveTwoShapeBloch.five_two_bloch_class_statement",
    validation: "not_checked",
  },
  uses: [
    "meqou-annexes:prop:bloch-group-quotient-construction",
    "prop:pre-archimedean-figure-eight-bloch-class",
  ],
  cites: ["suslin1991", "neumann-zagier1985", "zagier-dilogarithm", "thurston1978", "riley1972"],
  tags: ["bloch-group", "five-two-knot", "pre-archimedean", "dilogarithm", "gluing-equations"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "Remark changed (issue #20490, bean qou-ff52): the triangulation by four tetrahedra, cited until now, is proved in `prop:five-two-four-ideal-tetrahedra` (`QOU.Archimedean.FiveTwoFourTetrahedra.four_tetrahedra_tile`); its edge equations are the rows of item 3. The former wording called the rows gluing rows of the layered triangulation of the Farey word RL (probe, bean qou-yvyd); the proved gluing has the same shapes and the same two equations, but that the two gluings are the same is not claimed.",
    },
    {
      kind: "status",
      date: "2026-12-15",
      body:
        "Lean: `QOU/MassTheory/FiveTwoShapeBlochClass.lean` (namespace `QOU.Archimedean.FiveTwoShapeBloch`), sorry-free, lean-direct exit 0; axioms `propext`, `Classical.choice`, `Quot.sound`. The archimedean step is in `QOU/Transcendental/MassTheory/FiveTwoShapeRegulator.lean` (`regulator_fiveTwoClass`: D(3[y]) = VOL_5_2) and `FiveTwoShapeRegulator/SixEps.lean` (`VOL_5_2_eq_six_blochD`: VOL_5_2 = 6 D(ε)), one archimedean step each.",
    },
  ],
});
