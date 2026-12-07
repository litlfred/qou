import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-lichnerowicz",
  title: "Proof of Categorical Lichnerowicz identity from a $q$-Weitzenböck identity",
  uses: ["prop:categorical-lichnerowicz"],
  cites: ["lichnerowicz1963"],
});
