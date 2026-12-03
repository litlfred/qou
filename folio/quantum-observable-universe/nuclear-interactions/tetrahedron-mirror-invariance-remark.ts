import { remark } from "../../schema/builders";

export default remark({
  label: "rem:tetrahedron-mirror-invariance",
  interprets: "prop:tetrahedron-mirror-invariance",
  title: "Where a tetrahedron can hold handed energy",
  uses: ["prop:tetrahedron-mirror-invariance", "prop:chiral-holonomy-charge-symmetry"],
  tags: ["tetrahedron", "chirality", "framing", "isospin-tower"],
});
