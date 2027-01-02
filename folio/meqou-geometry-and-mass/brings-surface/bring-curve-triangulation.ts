import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-curve-triangulation",
  title: "Bring's curve is triangulated by 24 vertices, 90 edges and 60 triangles",
  lean: { ref: "qou:QOU.Brings.CurveChambers.bring_curve_homeo" },
  proofs: ["prf:bring-curve-triangulation"],
  uses: ["meqou-foundations:def:brings-surface", "fig:bring-plane-to-sphere"],
  tags: ["brings-surface", "triangulation", "symmetric-group", "icosahedral"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-yoqw. Replaces the assumed class `BringCurveRealisesTriangulation` (Broughton, Edge). The algebra (quintic roots, discriminant, chamber table, facts on S₅) is in `QOU/BringsSurface/CurveTriangulation/`, over commutative rings or integral domains; the topology is in `QOU/Transcendental/BringsSurface/CurveTriangulation/`, one theorem per file. `exists_bring_surface` in `BringSurfaceExists.lean` gives such an X." },
  ],
});
