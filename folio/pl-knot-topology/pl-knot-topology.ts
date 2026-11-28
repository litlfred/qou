import { paper, chapterRef } from "../schema/builders";

/**
 * Polygonal knots, braid closures and surfaces: the PL topology library that
 * Mathlib lacks, written as a textbook. Each statement block names the Lean
 * declaration that proves it (lean.ref); the narrative states the mathematics.
 */
export default paper({
  title: "Polygonal Knots, Braid Closures and Surfaces",
  authors: ["Frederick Carl Leitner"],
  affiliations: [],
  date: "2026-11-28",
  abstract:
    "We develop piecewise-linear knot theory in real three-space from first " +
    "principles, with every result formally verified. Polygonal links are " +
    "taken up to Reidemeister's Delta-moves. We give a criterion for a polygon " +
    "to be simple in terms of its edge parametrisation, show that triangles and " +
    "rectangles are unknots, and construct the closure of a braid word as an " +
    "explicit polygonal link whose components are the cycles of the braid's " +
    "permutation. A strand fixed by that permutation closes to an unknot. Finally we " +
    "set up embedded triangle complexes and show that the two components " +
    "of a pure two-strand braid closure cobound an embedded annulus.",
  chapters: [
    chapterRef({ dir: "introduction" }),
    chapterRef({ dir: "polygons" }),
    chapterRef({ dir: "unknots" }),
    chapterRef({ dir: "braid-closures" }),
    chapterRef({ dir: "surfaces" }),
  ],
});
