import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-bridge-holonomy-of-ideal-tetrahedra",
  of: "prop:two-bridge-holonomy-of-ideal-tetrahedra",
  title: "Proof: The matrices of a $2$-bridge knot are the holonomy of its ideal tetrahedra, over every commutative ring",
  uses: ["prop:two-bridge-holonomy-of-ideal-tetrahedra", "prop:two-bridge-one-loop-torsion"],
  lean: { ref: "qou:QOU.Core.OctahedralGluing.Word.exists_developingMap" },
});
