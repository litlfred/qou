import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weak-equiv-invariance",
  title: "Proof of Weak equivalence invariance of physical states",
  uses: ["prop:weak-equiv-invariance", "prop:vacuum-state", "lem:descent", "prop:cosimplicial-crossed-groupoid", "def:direct-limit-algebra"],
});
