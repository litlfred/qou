import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:hyperbolic-volume-topological-invariant",
  title: "The volume of a hyperbolic 3-manifold depends only on its topology (Mostow, Prasad, Gromov)",
  lean: {
    ref: "qou:QOU.HyperbolicVolume.volume_eq_of_homeomorph",
  },
  uses: ["meqou-geometry-and-mass:thm:gromov-thurston-volume", "thm:finite-volume-relative-simplicial-volume"],
  proofs: ["prf:hyperbolic-volume-topological-invariant"],
  cites: ["mostow1968", "prasad1973", "gromov1982", "culler1986"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Formalised: `QOU.HyperbolicVolume.volume_eq_of_homeomorph`, for any two fundamental domains of finite volume. Step 1 of the proof is `MathlibExt.StraightDegree.eq_or_eq_neg_of_marks`, step 2 is `closed_volume_le`, step 3 is `CuspSystem.volume_le`. The isometry of the full rigidity theorem is neither used nor formalised.",
    },
  ],
  tags: ["hyperbolic-volume", "simplicial-volume", "rigidity", "cusps", "topological-invariant"],
});
