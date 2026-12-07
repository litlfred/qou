import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shell-closure-stability",
  title: "Proof of Shell closure stability: categorical shell closures are local terminal objects",
  uses: ["prop:shell-closure-stability", "prop:confinement-sdp"],
});
