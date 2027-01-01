import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-chern-simons-zero",
  title: "Proof: the Chern–Simons invariant of the figure-eight knot is zero",
  uses: ["prop:figure-eight-chern-simons-zero", "meqou-geometry-and-mass:thm:figure-eight-complement", "prop:chern-simons-exact-constant"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Lean: `QOU.Core.FigureEightComplement.isSymplecticBasis_cusp`, `figOrder`, `figSigns`, `isSolution_fig` (finite data, over every commutative ring), `figureEight_exists_surgery`, `rogers_regular_re`, `figureEight_chernSimons`." },
  ],
});
