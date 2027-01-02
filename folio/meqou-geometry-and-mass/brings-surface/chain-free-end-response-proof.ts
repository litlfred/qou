import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chain-free-end-response",
  title: "Proof of the response at the free end of a chain",
  of: "prop:chain-free-end-response",
  tags: ["chain", "quantum-integer", "bilinear-form", "response"],
  uses: ["prop:chain-free-end-response"],
});
