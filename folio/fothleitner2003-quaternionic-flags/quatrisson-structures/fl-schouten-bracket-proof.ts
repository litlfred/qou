import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fl-schouten-bracket",
  title: "Proof of Proposition 3.2",
  of: "prop:fl-schouten-bracket",
  uses: ["prop:fl-schouten-bracket"],
  cites: ["fothleitner2003"],
});
