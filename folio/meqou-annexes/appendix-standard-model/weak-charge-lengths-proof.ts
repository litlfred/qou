import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weak-charge-lengths",
  title: "Proof of the lengths of weak isospin and hypercharge",
  uses: ["prop:weak-charge-lengths", "prop:strand-charges-are-holomorphic-differentials"],
});
