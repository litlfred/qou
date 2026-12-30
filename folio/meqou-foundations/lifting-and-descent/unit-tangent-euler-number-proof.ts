import { proof } from "../../schema/builders";

export default proof({
  label: "prf:unit-tangent-euler-number",
  title: "Proof of The Euler number of the tangent circle bundle of a triangulated surface is its Euler characteristic",
  uses: ["lem:unit-tangent-euler-number"],
  cites: ["milnor-stasheff1974"],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "First paragraph now writes out the Čech computation instead of asserting it (RT-3 pass 47, exposition note P15; owner card 2026-12-23 \"Fix all, one PR\"): the lift is TriSurface.tauFn, its antisymmetry tauFn_antisymm, the face coboundary tauFn_cob_on_face, integrality the face_gauss_bonnet field of OrientedTriangulation.valid (rank_rot), and the degree isomorphism TriSurface.deg_cob, exists_cob_of_deg_eq_zero and Vg_cocycle. Checked exactly on the tetrahedron, octahedron, icosahedron and 7-vertex torus (face sums 2, 2, 2, 0)." },
    { kind: "note", date: "2026-12-23", body: "Narrative of MathlibExt.SurfaceEulerNumber.euler_number_singular: first paragraph is CentralExtension.Cech.TriSurface.deg_chern_tangentCocycle with OrientedTriangulation.sum_faceChernInt; second is SimplicialComplexEuler.euler_simplicial (open-star good cover, EulerInclusionExclusion, SimplicialPieceContractible.piece_hequiv) with OrientedTriangulation.face_count." },
  ],
});
