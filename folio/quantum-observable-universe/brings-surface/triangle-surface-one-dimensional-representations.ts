import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:triangle-surface-one-dimensional-representations",
  title: "One-dimensional representations in the first eigenspace of a triangle surface",
  lean: { ref: "qou:QOU.BringsSurface.TriangleSurface.oneDimensionalRep_of_courant" },
  proofs: ["prf:triangle-surface-one-dimensional-representations"],
  uses: ["prop:courant-two-nodal-domains"],
  cites: ["fortierbourque2023"],
  tags: ["spectral-geometry", "triangle-groups", "representation-theory", "nodal-domains"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body:
        "Lean, standard axioms only: `oneDimensionalRep_of_courant` states both items; they are proved separately as `area_le_of_courant` and `noOneDimensionalRep_of_courant` (all in `QOU/Transcendental/BringsSurface/TriangleSurface/FromCourant/`). Courant's theorem is the explicit hypothesis `CourantTwoDomains`. The surface is given by its group in SL(2, R), with -1 in the group. The reflection group, Tits' theorem, the area of the triangle and the crossing of paths are proved in `MathlibExt/CoxeterChamber`, `MathlibExt/HyperbolicReflection` and `QOU/Transcendental/MathlibExt/HyperbolicReflection`. Bean qou-eezr.",
    },
  ],
});
