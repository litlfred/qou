import { proof } from "../../schema/builders";

export default proof({
  label: "prf:unit-tangent-euler-number",
  title: "Proof of The Euler number of the tangent circle bundle of a triangulated surface is its Euler characteristic",
  uses: ["lem:unit-tangent-euler-number"],
  cites: ["milnor-stasheff1974"],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "Narrative of MathlibExt.SurfaceEulerNumber.euler_number_singular: first paragraph is CentralExtension.Cech.TriSurface.deg_chern_tangentCocycle with OrientedTriangulation.sum_faceChernInt; second is SimplicialComplexEuler.euler_simplicial (open-star good cover, EulerInclusionExclusion, SimplicialPieceContractible.piece_hequiv) with OrientedTriangulation.face_count." },
  ],
});
