import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-sided-hecke-algebra-on-mixed-tensors",
  title: "Strands in both directions: the two-sided Hecke algebra on mixed tensor space",
  lean: { ref: "qou:QOU.SchurWeyl.MixedTensor.act_surjective" },
  proofs: ["prf:two-sided-hecke-algebra-on-mixed-tensors"],
  uses: ["prop:quantum-schur-weyl-duality"],
  cites: ["kosuda-murakami1993", "benkart-et-al1994", "halverson1996", "dipper-doty-stoll2014", "dipper-doty-stoll2013"],
  tags: ["two-sided-hecke-algebra", "mixed-tensor-space", "walled-brauer-algebra", "schur-weyl-duality"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 4). Lean: BraidKnotOctonion/MixedTensor. Part 1 is act (Algebra.lean) with act_surjective (Surjective.lean). Part 2 is TwoHecke.hw_ne_bot, onHw_simple and onHw_disjoint, part 3 is TwoHecke.onHw_joint_surjective (all in Simple.lean). The density step is exists_hwEnd_eq and eq_zero_of_hwEnd (Density.lean), over every field. The bent operator is in Bend.lean, the crossings of V and W in Crossing.lean and Slide.lean. The product of matrix algebras also uses eq_zero_of_hwEnd. Lean numbers the letters and generators from 0, and states part 1 for the operators that commute with E_i, F_i and the torus. The example of dimension 14 is a computation, not in Lean." },
  ],
});
