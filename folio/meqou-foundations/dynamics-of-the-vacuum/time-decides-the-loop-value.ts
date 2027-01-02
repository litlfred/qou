import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:time-decides-the-loop-value",
  title: "Time decides the loop value of a strand with two crossing eigenvalues",
  lean: { ref: "qou:QOU.BraidKnot.RibbonTwoEigenvalueLoop.two_eigenvalue_loop" },
  proofs: ["prf:time-decides-the-loop-value"],
  uses: ["def:quantum-universe", "thm:curl-is-twist", "prop:strand-dimension-duality"],
  cites: ["joyal1993", "turaev1994", "freyd-etal1985", "przytycki-traczyk1987"],
  tags: ["ribbon", "twist", "time-operator", "loop-value", "hecke", "skein-relation", "classical"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 20). Lean: BraidKnotOctonion/RibbonTwoEigenvalueLoop.lean, new with this page. two_eigenvalue_loop is item 1, over any commutative ring R, in an R-linear ribbon category with right duals and bilinear tensor product; there x and y need not be units. two_twists is the computation of item 2 in R. Lean writes composites in diagram order. The curls are ptrTwistWith_braiding and ptrTwistWith_braiding_inv of BraidKnotOctonion/RibbonHeckeDimension.lean, where ribbon_hecke_dimension is the case x = q, y = -1/q over a field. Not in Lean: the step from the equation on Y to the equation in R, the sentence on domains, items 3 and 4, the examples and the comparison with the skein rule." },
  ],
});
