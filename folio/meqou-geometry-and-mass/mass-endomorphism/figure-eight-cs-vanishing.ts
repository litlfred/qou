import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:figure-eight-cs-vanishing",
  renamedFrom: ["prop:figure-eight-chern-simons-zero"],
  title: "Vanishing of the Chern--Simons invariant of the figure-eight knot complement modulo $\\pi^2$",
  lean: { ref: "qou:QOU.HyperbolicVolume.Neumann.figureEight_exists_chernSimons", validation: "not_checked" },
  proofs: ["prf:figure-eight-cs-vanishing"],
  uses: [
    "thm:figure-eight-complement",
    "thm:hyperbolic-chern-simons-exists",
    "prop:neumann-exact-constant",
    "prop:hyperbolic-cs-orientation-sign",
  ],
  tags: ["figure-eight", "chern-simons", "ideal-tetrahedron"],
});
