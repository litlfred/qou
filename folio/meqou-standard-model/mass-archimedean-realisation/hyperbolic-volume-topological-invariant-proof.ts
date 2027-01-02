import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hyperbolic-volume-topological-invariant",
  of: "thm:hyperbolic-volume-topological-invariant",
  title: "Proof that the volume of a hyperbolic 3-manifold depends only on its topology",
  uses: [
    "thm:hyperbolic-volume-topological-invariant",
    "meqou-geometry-and-mass:thm:gromov-thurston-volume",
    "thm:finite-volume-relative-simplicial-volume",
  ],
  cites: [],
  lean: {
    ref: "qou:QOU.HyperbolicVolume.volume_eq_of_homeomorph",
  },
});
