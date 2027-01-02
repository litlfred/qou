import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:time-decides-the-loop-value",
  title: "Time decides the loop value of a strand with two crossing eigenvalues",
  lean: { ref: "qou:QOU.BraidKnot.RibbonTwoEigenvalueLoop.two_eigenvalue_loop" },
  proofs: ["prf:time-decides-the-loop-value"],
  uses: ["def:quantum-universe", "def:quantum-observable-universe", "def:fundamental-object", "thm:curl-is-twist", "prop:strand-dimension-duality"],
  cites: ["joyal1993", "turaev1994", "freyd-etal1985", "przytycki-traczyk1987"],
  tags: ["ribbon", "twist", "time-operator", "loop-value", "hecke", "skein-relation", "classical"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 20). Lean: two files, new with this page. BraidKnotOctonion/RibbonTwoEigenvalueLoop.lean has two_eigenvalue_loop (item 1, over any commutative ring R, in an R-linear ribbon category with right duals and bilinear tensor product; x and y need not be units) and two_twists (the computation of item 2 in R). BraidKnotOctonion/RibbonStrandOfDegree.lean has items 3 and 4, with A = r q and B = r/q, degree K = k + 1, and time s: degree_loop is A^K d = s [K] and s^2 B^k = A^(k+2); degree_time is (s B^k)^K = 1 and needs only a balanced category; odd_degree_time is (s B^k)^2 = 1, and s B^k = 1 for odd K. There [K] is qnum A B K, and s B^k is the g of the page. Lean assumes that the scalars act faithfully on the unit object and on Y; the page assumes it on Y, which implies the other. closeFirst_braiding is the cup of the proof of item 3, and turn_acts is the double braiding in front of the volume form. The curls are in BraidKnotOctonion/RibbonHeckeDimension.lean, where ribbon_hecke_dimension is the case x = q, y = -1/q over a field. Not in Lean: in item 2 the step from the equation on Y to the equation in R, that a decides d, the sentence on domains, the uniqueness of the cup in the proof of item 3, the rewriting with r, q and epsilon, the remarks on axiom W2 and on the grading, the examples, and the comparison with the skein rule." },
  ],
});
