import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gluing-certification-mechanical-reach",
  title: "Proof that exact gluing certificates hold at every root and need no degree or tetrahedron bound",
  uses: [
    "thm:gluing-certification-mechanical-reach",
    "thm:gluing-equations-do-not-detect-hyperbolicity",
  ],
  cites: ["thurston1978", "neumann-zagier1985"],
});
