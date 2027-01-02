import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:suq2-left-laplacian",
  title: "On quantum $SU(2)$ no left-linear Laplacian satisfies the Weitzenböck formula",
  proofs: ["prf:suq2-left-laplacian"],
  lean: { ref: "qou:QOU.QuantumGroup.SUq2LeftLaplacian.no_left_laplacian" },
  uses: ["prop:podles-spinor-curvature-trace"],
  cites: ["mesland-rennie2024"],
  tags: ["lichnerowicz", "weitzenbock", "quantum-su2", "q-deformation"],
});
