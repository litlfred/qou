import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bloch-class-of-twist-knots",
  of: "prop:bloch-class-of-twist-knots",
  title: "Proof: Bloch classes from the state sum of a twist knot",
  uses: ["prop:bloch-class-of-twist-knots"],
  lean: { ref: "qou:QOU.Archimedean.TwistKnotNahm.twistClass_mem_blochGroup_isAlgClosed" },
});
