import { proof } from "../../schema/builders";

export default proof({
  label: "prf:thurston-volume-additivity",
  title: "Proof of Thurston additivity of hyperbolic volume over ideal tetrahedra",
  uses: [
    "prop:thurston-volume-additivity",
    "thm:kummer-bloch-wigner-identity",
  ],
  cites: ["thurston1978", "francaviglia2003", "milnor1982", "gromov1982"],
});
