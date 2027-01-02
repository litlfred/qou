import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:one-loop-invariant-under-moves",
  title: "The 1-loop invariant of an ideal triangulation does not change under 2–3 and 0–2 moves",
  lean: { ref: "qou:OneLoopTorsion.CuspedSolution.hasOneLoop_iff_of_eqvGen" },
  proofs: ["prf:one-loop-invariant-under-moves"],
  uses: ["thm:two-three-move", "meqou-standard-model:prop:two-bridge-one-loop-torsion"],
  cites: ["dimofte-garoufalidis-2013", "pandey-wong-2023", "kalelkar-schleimer-segerman2024", "thurston1978"],
  tags: ["one-loop", "ideal-triangulation", "pachner-move", "gluing-equations", "figure-eight"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 21). Lean: item 1 is hasOneLoop_iff_of_eqvGen, item 2 is exists_oneLoop_eq (Topology/OneLoop/TriangulationChain.lean). Item 3 is IsTwoThree.solves_edges_iff, solves_curve_iff and exists_loop, TwoThree from exists_twoThree (PachnerTwoThreeInvariant.lean), and IsZeroTwo.solves_curve_iff and exists_loop. Item 4 (a) is exists_figOpen_solution (TriangulationMoveExample.lean); (b) is exists_figThree_solution and isUnit_three_of_twoThree (FigureEightThreeTetrahedra.lean, new). In Lean a triangulation is a finite face pairing, and the number of edges is part of its data; that the link is then a torus is not a Lean statement. A corresponding curve is defined by a condition on the rows of exponents. Not in Lean: that these face pairings are manifolds, and the remark that the value is a unit exactly when 3 is. A script (not in the repository) compares the invariant numerically for six knots and 25 triangulations each, after random 2-3 moves." },
  ],
});
