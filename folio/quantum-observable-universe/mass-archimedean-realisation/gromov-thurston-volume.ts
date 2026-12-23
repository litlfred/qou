import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:gromov-thurston-volume",
  title: "The volume of a closed hyperbolic 3-manifold is its simplicial volume times the regular ideal tetrahedron (Gromov, Thurston)",
  lean: {
    ref: "qou:QOU.HyperbolicVolume.exists_volume_eq_mul_simplicialVolume",
  },
  uses: ["prop:straight-volume-fundamental-cycle", "prop:smearing-simplicial-volume"],
  proofs: ["prf:gromov-thurston-volume"],
  cites: ["thurston1978", "gromov1982"],
  tags: ["simplicial-volume", "hyperbolic-volume", "smearing", "straightening", "regular-ideal-tetrahedron"],
});
