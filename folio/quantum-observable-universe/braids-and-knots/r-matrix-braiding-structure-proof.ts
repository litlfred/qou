import { proof } from "../../schema/builders";

export default proof({
  label: "prf:r-matrix-braiding-structure",
  of: "prop:r-matrix-braiding-structure",
  title: "Proof of the Yang–Baxter equation and the braid representation",
  uses: ["prop:r-matrix-braiding-structure", "prop:braid-action-tensor"],
  cites: ["drinfeld1985", "kassel1995", "jimbo1986"],
  lean: { ref: "qou:BraidKnotOctonion.r_matrix_braiding_structure" },
});
