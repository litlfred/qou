import { prose } from "../../schema/builders";

/**
 * Lean behind this text, in MathlibExt/TileIntegral:
 * the state of an arc is a difference of regions: Diagram (Crossing.jj, rr, nn, jj_add_nn, rr_add_nn);
 * the quadratic form and its symmetry: form_symm, gaussian_polar;
 * the integral keeps the neutral states: Lines.integral_line, Basic.integral_eq;
 * the exact equations of a diagram: Diagram.diagram_step;
 * a sum that may be shifted (a hypothesis, the structure Summation): Knots.summation_recursion.
 */
export default prose({
  label: "prose:link-diagram-integral",
  title: "The diagram and the integral",
  uses: ["thm:crossing-is-a-phase-times-five-tiles"],
});
