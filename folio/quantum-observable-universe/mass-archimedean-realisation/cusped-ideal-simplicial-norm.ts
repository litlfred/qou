import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:cusped-ideal-simplicial-norm",
  title: "Hyperbolic 3-manifolds with cusps: the norm of a cycle of ideal tetrahedra is its volume divided by that of the regular ideal tetrahedron",
  lean: {
    ref: "qou:QOU.HyperbolicVolume.CuspSystem.isGLB_l1",
  },
  uses: ["thm:rivin-concavity-one-tetrahedron", "thm:kummer-bloch-wigner-identity"],
  proofs: ["prf:cusped-ideal-simplicial-norm"],
  cites: ["thurston1978", "gromov1982", "frigerio-moraschini2021"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Not formalised in Lean: that a complete orientable hyperbolic 3-manifold of finite volume has a system of cusps and horoballs as in the theorem (the thick-thin decomposition), and that the norm of this theorem is the relative simplicial volume. The statement on ideal triangulations is `CuspSystem.isGLB_l1_of_tiling`. The rank bound of Step 4 is formalised over any commutative ring in any dimension (`Cusps.Quot.exists_proportional`), and the inequality of Steps 2 to 5 for any alternating invariant cocycle with values at most $V$ in any dimension (`Horo.exists_rep_le`).",
    },
  ],
  tags: ["simplicial-volume", "hyperbolic-volume", "smearing", "cusps", "ideal-tetrahedra", "regular-ideal-tetrahedron"],
});
