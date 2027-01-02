import { proof } from "../../schema/builders";

export default proof({
  label: "prf:collision-augmented-dirichlet-separation",
  of: "prop:collision-augmented-dirichlet-separation",
  title: "Proof of complementary-slackness tie flatness and quadratic Dirichlet separation",
  uses: [
    "prop:collision-augmented-dirichlet-separation",
    "def:collision-transition",
    "prop:collision-gap-threshold",
  ],
  lean: { ref: "qou:QOU.Confinement.collision_augmented_dirichlet_separation" },
});
