import { remark } from "../../schema/builders";

export default remark({
  label: "rem:cl3-zeta5-geometric-realization",
  renamedFrom: ["conj:cl3-zeta5-geometric-realization"],
  title:
    "Geometric realisation of $\\mathrm{Cl}_3(2\\pi/5)$ as a Bring-natural depth-3 invariant",
  lean: { ref: "qou:QOU.BraidKnot.Cl3Zeta5GeometricRealization", validation: "stub" },
  uses: [
    "meqou-annexes:rem:transcendental-accounting",
    "meqou-geometry-and-mass:thm:finite-volume-rogers-complex-volume",
  ],
  cites: ["bloch2000", "kontsevich1995", "zagier1986", "zhao2010-standard-relations"],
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
