import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-bridge-one-loop-torsion",
  title: "For a $2$-bridge knot, the $1$-loop invariant of the octahedral triangulation is the inverse adjoint torsion, over every commutative ring",
  lean: {
    ref: "qou:QOU.Core.OctahedralGluing.Word.exists_hasInvTorsion_solution",
    validation: "validated",
  },
  proofs: ["prf:two-bridge-one-loop-torsion"],
  cites: ["garoufalidis-yoon-2024", "ohtsuki-takata-2015"],
  tags: ["one-loop", "adjoint-torsion", "two-bridge", "ideal-triangulation", "gluing-equations", "figure-eight"],
});
