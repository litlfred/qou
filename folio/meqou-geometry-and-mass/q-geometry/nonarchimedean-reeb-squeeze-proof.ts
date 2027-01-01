import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nonarchimedean-reeb-squeeze",
  renamedFrom: ["prf:surreal-squeeze"],
  title: "Proof of the non-archimedean infinitesimal squeeze inequality",
  of: "lem:nonarchimedean-reeb-squeeze",
  uses: ["lem:nonarchimedean-reeb-squeeze"],
});
