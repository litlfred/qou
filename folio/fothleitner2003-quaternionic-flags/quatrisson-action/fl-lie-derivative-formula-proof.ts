import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fl-lie-derivative-formula",
  title: "Proof of Theorem 6.1",
  of: "thm:fl-lie-derivative-formula",
  uses: ["thm:fl-lie-derivative-formula", "fl-intrinsic-derivative-setup", "def:fl-mult-act"],
  cites: ["fothleitner2003", "luweinstein1990"],
});
