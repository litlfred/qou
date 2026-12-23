import { proof } from "../../schema/builders";

export default proof({
  label: "prf:arnold-sphere-asymptotic-linking",
  title: "Proof: asymptotic linking on $S^3$",
  of: "thm:arnold-sphere-asymptotic-linking",
  uses: ["thm:arnold-sphere-asymptotic-linking", "thm:helicity-asymptotic-linking"],
});
