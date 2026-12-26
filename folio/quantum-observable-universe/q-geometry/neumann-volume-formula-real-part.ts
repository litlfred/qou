import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:neumann-volume-formula-real-part",
  title:
    "Neumann's volume formula for a hyperbolic Dehn surgery: the real part of Neumann's Theorem 1",
  lean: {
    ref: "qou:QOU.HyperbolicVolume.Neumann.Surgery.volume",
    validation: "not_checked",
  },
  uses: ["prop:futer-gueritaud-volume-maximization"],
  cites: ["neumann-cspaper", "neumann-zagier1985"],
  proofs: ["prf:neumann-volume-formula-real-part"],
  tags: [
    "hyperbolic-volume",
    "dehn-surgery",
    "neumann-zagier",
    "dilogarithm",
    "gluing-equations",
    "ideal-tetrahedron",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "New block for a QOU.Core Lean module with no block (bean qou-whlc, epic qou-qm2d). Module: lean/QOU/Transcendental/HyperbolicVolume/Neumann/Statement.lean (`Surgery.volume`, from `realPart` in Neumann/RealPart.lean), no sorry and no axiom. Core modules covered (shard 2, W2): AngledGluingSymplectic (`IsTangent.symplectic`, Neumann Lemma 3.2), NeumannGluingEquations (`IsSolution`, `isSolution_iff`, `IsCoreLength.mul_add_star` = Lemma 3.1, `sum_length`, `sum_sub_star`), SurfacePeriods (`IsSymplecticBasis.bilinear`, the Riemann bilinear relation on the vertex links). The volume step uses `quotientVolume_eq_sum_D` (Prop. thurston-volume-additivity) and `KummerRadial.kummer`. Neumann's full Theorem 1 is `neumannTheorem1_of`, conditional on the hypothesis `ChernSimonsPart` (Yoshida's analyticity theorem and Dupont's Bloch-group theorem, not formalised); it is not stated in this block.",
    },
  ],
});
