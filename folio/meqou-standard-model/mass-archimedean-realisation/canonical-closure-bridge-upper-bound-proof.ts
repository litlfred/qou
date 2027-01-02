import { proof } from "../../schema/builders";

export default proof({
  label: "prf:canonical-closure-bridge-upper-bound",
  of: "prop:canonical-closure-bridge-upper-bound",
  title: "Proof that the canonical closure has bridge number at most $2A+1$",
  uses: ["prop:canonical-closure-bridge-upper-bound", "def:canonical-braid-interface-composition"],
  cites: ["blair-kjuchukova-velazquez-villanueva2020"],
  citedSteps: [{ cite: "blair-kjuchukova-velazquez-villanueva2020" }],
});
