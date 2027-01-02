import { proof } from "../../schema/builders";

export default proof({
  label: "prf:octahedral-quartic-pencil",
  of: "prop:octahedral-quartic-pencil",
  title: "Proof for the quartics with the symmetry of the cube",
  uses: ["prop:octahedral-quartic-pencil"],
  lean: { ref: "qou:QOU.EightfoldWay.OctahedralQuartics.octahedral_quartic_pencil" },
});
