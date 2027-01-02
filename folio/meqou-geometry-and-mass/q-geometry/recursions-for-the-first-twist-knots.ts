import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:recursions-for-the-first-twist-knots",
  title: "Recursions for the coloured Jones polynomials of the first four twist knots",
  lean: { ref: "qou:QOU.BraidKnot.AJSixOne.coloredJones61_recursion" },
  proofs: ["prf:recursions-for-the-first-twist-knots"],
  uses: ["thm:coloured-jones-twist-knots", "prop:coloured-jones-q-holonomic", "prop:a-polynomial-of-figure-eight-from-gluing"],
  cites: ["garoufalidis2004", "takata2004", "garoufalidis-sun2010", "le2006"],
  tags: ["coloured-jones", "twist-knot", "q-holonomic", "a-polynomial", "creative-telescoping"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 15). Lean: 6_1 is coloredJones61_recursion, 5_2 is fiveTwoOperator_annihilates (AJFiveTwoAnnihilation), 4_1 is figureEightOperator_annihilates (AJFigureEightAnnihilation), multiplied on the page by the unit m^8 q^2; the signs of the recursions of 5_2 and 6_1 are changed. The trefoil in Lean is trefoilOperator_annihilates (AJTrefoilAnnihilation), over a field, for the sum of Rosso and Jones with q = w^4, and for the mirror image: the page has q^{-1} in place of q, and its proof over every ring is on the page only. Item 2: trefoilOperator_specializes, figureEightOperator_specializes, fiveTwoOperator_specializes, sixOne_specializes. That J is the coloured Jones polynomial: eval_cj_sixOne, eval_cj_fiveTwo, eval_cj_figureEight, eval_cj_trefoil (TwistKnotColouredJonesExamples). For the trefoil the Lean sum of Rosso and Jones is joined to this by coloredJonesTrefoil_eq_coloredJonesAt' only if q and q^N are not 1." },
  ],
});
