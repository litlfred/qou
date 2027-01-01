import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weak-charge-lengths",
  title: "Proof of the lengths of weak isospin and hypercharge",
  uses: ["prop:weak-charge-lengths", "meqou-geometry-and-mass:prop:bring-hodge-splitting-s5"],
});
