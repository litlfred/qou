import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:unit-tangent-euler-number",
  title: "The Euler number of the tangent bundle of a closed oriented surface is its Euler characteristic",
  lean: { ref: "qou:CentralExtension.Cech.OrientedTriangulation.euler_number_tangent", validation: "leanok" },
  uses: [],
  provedIn: { cite: "milnor-stasheff1974", locator: "Cor. 11.12" },
  tracking: ["qou-n0wz"],
  cites: ["milnor-stasheff1974"],
  tags: ["euler-class", "euler-characteristic", "unit-tangent-bundle", "classical"],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "Lean (bean qou-n0wz): OrientedTriangulation.euler_number_tangent proves, for every closed connected oriented triangulated surface given by its combinatorics, that the Čech first Chern class of the tangent cocycle has degree V − E + F (example: the tetrahedron, with 2). The degree is the isomorphism Ȟ²(S; ℤ) ≅ ℤ built from the triangulation. Steps not in Lean: a closed smooth surface has a triangulation; the tangent cocycle of the triangulation is the unit tangent bundle of the smooth surface; the degree is evaluation on [S]; V − E + F is the Euler characteristic. For the smooth statement the citation of Milnor–Stasheff therefore stays as the proof." },
    { kind: "note", date: "2026-12-11", body: "Case (c), owner card 2026-12-11 (\"Split: prove, cite, remark\" for thm:qu-to-qou): item 2 of thm:qu-to-qou cites this lemma. Milnor–Stasheff Cor. 11.12 states that for a smooth compact oriented manifold M the Euler number <e(τ_M), μ_M> equals χ(M); the surface case is the statement here. The Euler class of the unit tangent circle bundle is that of the oriented 2-plane bundle TS, since a circle bundle and its associated oriented plane bundle have the same Euler class. Lean formalisation: bean qou-n0wz." },
  ],
});
