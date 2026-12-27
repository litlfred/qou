import { proof } from "../../schema/builders";

export default proof({
  label: "prf:einstein-equation-frame-variation",
  of: "prop:einstein-equation-frame-variation",
  title: "Proof of the frame equation",
  uses: ["prop:einstein-equation-frame-variation", "prop:palatini-trace-reversal"],
});
