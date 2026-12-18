import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fl-action-multiplicative",
  sketch: true,
  title: "Proof of Proposition 5.4",
  of: "prop:fl-action-multiplicative",
  uses: ["prop:fl-action-multiplicative"],
  cites: ["fothleitner2003"],
});
