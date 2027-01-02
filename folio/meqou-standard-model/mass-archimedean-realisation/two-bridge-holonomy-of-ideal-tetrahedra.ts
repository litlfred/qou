import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-bridge-holonomy-of-ideal-tetrahedra",
  title: "The matrices of a $2$-bridge knot are the holonomy of its ideal tetrahedra, over every commutative ring",
  lean: { ref: "qou:QOU.Core.OctahedralGluing.Word.exists_developingMap" },
  proofs: ["prf:two-bridge-holonomy-of-ideal-tetrahedra"],
  uses: ["prop:two-bridge-one-loop-torsion"],
  cites: ["riley1972", "thurston1978", "kim-kim-yoon2018", "garoufalidis-yoon-2024"],
  tags: ["two-bridge", "ideal-triangulation", "developing-map", "holonomy", "figure-eight"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 22). Lean: items 2 and 3 are exists_developingMap (BraidKnotOctonion/Topology/OneLoop/DevelopingMap.lean); the points are the definition dev, the brackets are dev_N_dt, dev_S_dt and dev_I_dt, and the shapes are dev_shape. Item 1 is mu_polar and sig_polar (FixedPoints.lean), (2) and (3) in the proof are lab_inv_mul, hol_succ and hol_mu. In Lean the letter true is the right side. The theorem says that points and a flat cocycle exist; which points they are is in the proof. The existence of the numbers x_i is a hypothesis there, and is supplied by the Lean of prop:two-bridge-one-loop-torsion. Formula (4) in the proof is not a Lean lemma; Lean proves item 1 and the units by Word.exists_state and IsRec.next (Holonomy.lean). The elements theta(F) are dehnEl; that the product around each edge is 1 is FlatCocycle.edge_walk. Not in Lean: under which strands the way through a face goes, the sentences on the missing tetrahedra, that the cocycle gives the representation of the fundamental group of the glued space, the paragraph on the complex numbers, and the points of the figure-eight example. A script (not in the repository) checks the table and the gluing at each crossing for 516 solutions modulo primes." },
  ],
});
