import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-reeb-rotation",
  title: "Proof of the figure-eight knot operator acts unitarily on $V_{(2,1)}$",
  of: "prop:figure-eight-reeb-rotation",
  uses: ["prop:figure-eight-reeb-rotation", "prop:hoefsmit-binding-amplitude"],
  cites: ["hoefsmit1974", "wenzl1988c"],
  lean: { ref: "qou:QOU.BraidsAndKnots.figureEightOp_eigenvalue_unit_modulus" },
});
