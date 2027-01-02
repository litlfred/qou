import { prose } from "../../schema/builders";

/**
 * Lean behind this text, in MathlibExt/TileIntegral: Moves (kink, kink_unique, bigon_iff, bigon_side, bigon_ends, triangle,
 * kink_shape); two_smul_bigon in QOU/MassTheory/DiagramBlochClass; diagramClass_moves in
 * QOU/MassTheory/DiagramBlochClassMoves; IndependentStrands (fullTurn_eq_phase); Basic
 * (exponents_eq_zero). Regions.regNum_turn for the direction of time.
 */
export default prose({
  label: "prose:link-diagram-moves",
  title: "Other diagrams, independent strands, and what is not proved",
  uses: ["thm:region-equations-of-a-link-diagram", "thm:links-from-braid-words", "prop:strands-split", "prop:bloch-class-under-the-moves", "thm:link-diagram-of-degree-k", "prop:regions-are-octahedron-edges"],
  cites: ["cho-murakami2015", "polyak2010", "garoufalidis-le2011-nahm"],
});
