import { paper, chapterRef } from "../schema/builders";

/**
 * Formalization blueprint of classical piecewise-linear knot theory after
 * Reidemeister (1932) and Alexander (1923), staged for Mathlib contribution.
 * Each statement block names the Lean declaration that proves it (lean.ref);
 * the narrative states the classical mathematics with zero original-research
 * authorship claim.
 */
export default paper({
  title: "Polygonal Knots, Braid Closures and Surfaces",
  authors: [],
  affiliations: [],
  date: "2026-12-01",
  abstract:
    "Formalization blueprint of classical piecewise-linear knot theory after " +
    "Reidemeister (1932) and Alexander (1923), staged for Mathlib contribution. " +
    "Piecewise-linear knot theory in real three-space is developed from first " +
    "principles, with every result formally verified in Lean 4. Polygonal links " +
    "are taken up to Reidemeister's Delta-moves. A criterion for a polygon to be " +
    "simple is given in terms of its edge parametrisation, triangles and " +
    "rectangles are shown to be unknots, and the closure of a braid word is " +
    "constructed as an explicit polygonal link whose components are the cycles " +
    "of the braid's permutation. A strand fixed by that permutation closes to " +
    "an unknot. Finally embedded triangle complexes are set up and the two " +
    "components of a pure two-strand braid closure are shown to cobound an " +
    "embedded annulus.",
  chapters: [
    chapterRef({ dir: "introduction" }),
    chapterRef({ dir: "polygons" }),
    chapterRef({ dir: "unknots" }),
    chapterRef({ dir: "braid-closures" }),
    chapterRef({ dir: "surfaces" }),
  ],
});
