import { remark } from "../../schema/builders";

export default remark({
  label: "rem:cl3-zeta5-geometric-realization",
  renamedFrom: ["conj:cl3-zeta5-geometric-realization"],
  title:
    "Geometric realisation of $\\mathrm{Cl}_3(2\\pi/5)$ as a Bring-natural depth-3 invariant",
  uses: [
    "rem:transcendental-accounting",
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
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Recast from conjecture to remark (owner card 2026-12-11, \"Apply all\"): it poses an open question with three candidate answers, not a statement. The Lean carrier `Cl3Zeta5GeometricRealization` (a free type of invariants with a free evaluation map, satisfied by taking the invariants to be the reals) was retired to fsh-guts. Bean qou-uai6 tracks making one candidate precise enough to state as a conjecture." },
  ],
});
