import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gromov-thurston-volume",
  of: "thm:gromov-thurston-volume",
  title: "Proof that the volume of a closed hyperbolic 3-manifold is its simplicial volume times the regular ideal tetrahedron",
  uses: [
    "prop:straight-volume-fundamental-cycle",
    "prop:smearing-simplicial-volume",
    "thm:rivin-concavity-one-tetrahedron",
    "thm:kummer-bloch-wigner-identity",
    "thm:ideal-tetrahedron-volume",
  ],
  cites: ["thurston1978", "gromov1982"],
  lean: {
    ref: "qou:QOU.HyperbolicVolume.exists_volume_eq_mul_simplicialVolume",
  },
  citedSteps: [{ cite: "milnor1982" }],
});
