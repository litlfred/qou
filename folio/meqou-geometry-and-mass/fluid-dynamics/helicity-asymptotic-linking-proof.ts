import { proof } from "../../schema/builders";

export default proof({
  label: "prf:helicity-asymptotic-linking",
  title: "Proof: helicity is the mean asymptotic linking number",
  of: "thm:helicity-asymptotic-linking",
  uses: ["thm:helicity-asymptotic-linking"],
});
