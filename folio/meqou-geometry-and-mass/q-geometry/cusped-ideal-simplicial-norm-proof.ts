import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cusped-ideal-simplicial-norm",
  of: "thm:cusped-ideal-simplicial-norm",
  title: "Proof that the norm of a cycle of ideal tetrahedra is its volume divided by that of the regular ideal tetrahedron",
  uses: [
    "thm:cusped-ideal-simplicial-norm",
    "prop:smearing-simplicial-volume",
    "prf:gromov-thurston-volume",
    "thm:rivin-concavity-one-tetrahedron",
    "thm:kummer-bloch-wigner-identity",
  ],
  cites: ["thurston1978"],
  lean: {
    ref: "qou:QOU.HyperbolicVolume.CuspSystem.isGLB_l1",
  },
});
