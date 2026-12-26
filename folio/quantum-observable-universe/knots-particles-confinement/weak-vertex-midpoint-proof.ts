import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weak-vertex-midpoint",
  title: "Proof: the weak vertex is a multiple of the symmetric crossing",
  uses: ["prop:weak-vertex-midpoint", "prop:weak-vertex-left-projector"],
});
