import { prose } from "../../schema/builders";

/**
 * Lean behind the steps, where no page of its own exists yet:
 * steps 1 and 2: QOU.BraidsAndKnots.StrandSeries (PowerSums, FigureEightDegree, VanishingColours);
 *   the forced product is linkedEuler_eq with eq_prod_of_vanish;
 * step 3: QOU.Core.GluingLattice, QOU.MassTheory.UniversalGluingRing, QOU.MassTheory.FigureEightUniversalClass.
 */
export default prose({
  label: "prose:strand-hyperbolic-volume",
  title: "Where the hyperbolic volume comes from",
  uses: ["prop:strand-dimension-duality", "prop:koszul-dirac", "prop:pre-archimedean-figure-eight-bloch-class"],
});
