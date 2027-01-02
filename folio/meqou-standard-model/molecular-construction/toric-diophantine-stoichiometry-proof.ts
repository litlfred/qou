import { proof } from "../../schema/builders";

export default proof({
  label: "prf:toric-diophantine-stoichiometry",
  title:
    "Proof of Diophantine reaction kernel, Hess's law, toric binomials, and canonical stoichiometric circuits",
  uses: [
    "thm:toric-diophantine-stoichiometry",
    "def:iterated-confinement-layer",
    "thm:adiabatic-confinement-gap-stability",
  ],
  cites: ["sturmfels-thomas1997"],
});
