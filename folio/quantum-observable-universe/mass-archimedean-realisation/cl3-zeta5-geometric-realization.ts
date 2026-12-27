import { remark } from "../../schema/builders";

export default remark({
  label: "rem:cl3-zeta5-geometric-realization",
  renamedFrom: ["conj:cl3-zeta5-geometric-realization"],
  title:
    "Geometric realisation of $\\mathrm{Cl}_3(2\\pi/5)$ as a Bring-natural depth-3 invariant",
  lean: { ref: "qou:QOU.BraidKnot.Cl3Zeta5GeometricRealization", validation: "stub" },
  uses: [
    "conj:joint-galois-braid-action",
    "rem:transcendental-accounting",
    "thm:complex-volume-rogers",
  ],
  cites: ["bloch2000", "kontsevich1995", "zagier1986", "zhao2010-standard-relations", "neumann2004"],
  tags: [
    "tier:S",
    "depth-3",
    "Cl_3",
    "zeta-5",
    "bring",
    "S5-symmetry",
    "hyperbolic-4-manifold",
    "chern-simons",
    "moduli-space-iterated-integral",
    "graded-mikusinski",
    "open-problem",
  ],
});
