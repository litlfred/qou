import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gluing-certification-mechanical-reach",
  title: "Proof that the edge equations of the listed triangulations hold at every root of the shape-field polynomial",
  uses: [
    "thm:gluing-certification-mechanical-reach",
    "thm:gluing-equations-do-not-detect-hyperbolicity",
  ],
  cites: ["thurston1978", "neumann-zagier1985"],
});
