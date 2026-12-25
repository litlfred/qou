import QOU.Core.Cech.TriSurface
import QOU.BringsSurface.BringLiftedTriangulation

/-!
# Bring's surface as a `TriSurface`

The 24-vertex, 90-edge, 60-triangle triangulation `QOU.Brings.LiftedTriangulation.triangles`
(the `A₅`-equivariant 3-sheeted cover of the icosahedron, branched over its 12 vertices), packed
as a `CentralExtension.Cech.TriSurface` with its dual-path certificate and discrete
Gauss–Bonnet data. The tables are generated from that triangle list (faces in the same order and
orientation; edges sorted; paths from a breadth-first tree of the dual graph rooted at face `0`;
link ranks start at the smallest neighbour) and every fact is re-checked here by the kernel.

## Results, all by `decide +kernel`

* `bring_faces_eq`: the faces are exactly the triangles of `LiftedTriangulation.triangles`.
* `bring_valid`: all the conditions of `TriSurface.Valid`: the path certificate, each edge in two
  faces with opposite orientations, the link and opposite-vertex data, and the face-by-face
  Gauss–Bonnet identity scaled by `90` (link degrees are `10` and `5`, both dividing `90`).
* `bring_sum_faceChernInt`: `Σ_f faceChernInt f = −6 = 24 − 90 + 60`.
* `bring_sum_coneDefect90_eq_euler`: the cone defects sum to `90 · (24 − 90 + 60)`.
* `bring_face_count`: the alternating count of the nonempty vertex sets lying in a triangle is
  `−6`; with `MathlibExt.BringSurfaceEuler.bring_euler` this is the Euler characteristic of the
  realised surface in singular homology.

So the combinatorial half of `deg c₁(T) = χ = −6` holds on this triangulation of Bring's
surface.
The identification of the triangulated surface with Bring's curve is cited in
`BringLiftedTriangulation` (uniqueness of the genus-4 surface with an `A₅`-action of signature
`(2, 5, 5)`), not proved.

No `sorry`, no axiom, no empirical input.

-- Ref: [leitner2026] lifting-and-descent, route R3 on Bring's surface (bean qou-mlo7)
-/

set_option autoImplicit false

namespace CentralExtension.Cech.Bring

/-- Bring's surface: 24 vertices, 90 edges, 60 oriented faces. -/
def bring : TriSurface 24 90 60 where
  fA := ![12, 14, 13, 12, 13, 19, 12, 18, 14, 12, 17, 18, 12, 19, 17, 13, 14, 20, 13, 15, 19, 13, 20, 15, 14, 18, 16, 14, 16, 20, 15, 23, 19, 15, 20, 21, 15, 21, 23, 16, 18, 22, 16, 21, 20, 16, 22, 21, 17, 22, 18, 17, 19, 23, 17, 23, 22, 21, 22, 23]
  fB := ![2, 1, 0, 1, 7, 0, 6, 2, 0, 5, 6, 0, 7, 5, 0, 2, 8, 1, 3, 7, 1, 8, 3, 1, 6, 4, 2, 4, 8, 2, 11, 7, 3, 8, 9, 3, 9, 11, 3, 6, 10, 4, 9, 8, 4, 10, 9, 4, 10, 6, 5, 7, 11, 5, 11, 10, 5, 10, 11, 9]
  fC := ![1, 0, 2, 7, 0, 1, 2, 0, 6, 6, 0, 5, 5, 0, 7, 8, 1, 2, 7, 1, 3, 3, 1, 8, 4, 2, 6, 8, 2, 4, 7, 3, 11, 9, 3, 8, 11, 3, 9, 10, 4, 6, 8, 4, 9, 9, 4, 10, 6, 5, 10, 11, 5, 7, 10, 5, 11, 11, 9, 10]
  eA := ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10, 10, 11, 11, 11, 11, 11]
  eB := ![1, 2, 5, 6, 7, 13, 14, 17, 18, 19, 2, 3, 7, 8, 12, 14, 15, 19, 20, 4, 6, 8, 12, 13, 16, 18, 20, 7, 8, 9, 11, 13, 19, 20, 21, 23, 6, 8, 9, 10, 14, 18, 20, 21, 22, 6, 7, 10, 11, 12, 18, 19, 22, 23, 10, 12, 14, 16, 17, 22, 11, 12, 13, 15, 17, 23, 9, 13, 14, 15, 16, 21, 10, 11, 15, 16, 20, 22, 23, 11, 16, 17, 18, 21, 23, 15, 17, 19, 21, 22]
  paths := ![[],
    [(0, -1), (17, 1), (11, 1), (18, 1), (10, 1)],
    [(1, 1), (25, -1), (19, -1), (26, -1), (10, 1)],
    [(14, -1)],
    [(5, 1), (1, 1), (25, -1), (19, -1), (26, -1), (10, 1)],
    [(17, 1), (11, 1), (18, 1), (10, 1)],
    [(22, 1)],
    [(25, -1), (19, -1), (26, -1), (10, 1)],
    [(6, -1), (0, -1), (17, 1), (11, 1), (18, 1), (10, 1)],
    [(55, 1), (22, 1)],
    [(58, -1), (54, -1), (57, -1), (20, 1), (22, 1)],
    [(8, -1), (25, -1), (19, -1), (26, -1), (10, 1)],
    [(61, -1), (14, -1)],
    [(9, 1), (17, 1), (11, 1), (18, 1), (10, 1)],
    [(64, 1), (60, 1), (63, 1), (12, -1), (14, -1)],
    [(21, 1), (24, 1), (20, 1), (22, 1)],
    [(13, -1), (16, -1), (12, -1), (14, -1)],
    [(10, 1)],
    [(27, 1), (65, -1), (46, 1), (61, -1), (14, -1)],
    [(12, -1), (14, -1)],
    [(11, 1), (18, 1), (10, 1)],
    [(67, -1), (21, 1), (24, 1), (20, 1), (22, 1)],
    [(18, 1), (10, 1)],
    [(16, -1), (12, -1), (14, -1)],
    [(36, -1), (59, 1), (45, -1), (55, 1), (22, 1)],
    [(19, -1), (26, -1), (10, 1)],
    [(20, 1), (22, 1)],
    [(68, 1), (13, -1), (16, -1), (12, -1), (14, -1)],
    [(24, 1), (20, 1), (22, 1)],
    [(26, -1), (10, 1)],
    [(63, 1), (12, -1), (14, -1)],
    [(65, -1), (46, 1), (61, -1), (14, -1)],
    [(32, -1), (11, 1), (18, 1), (10, 1)],
    [(69, -1), (16, -1), (12, -1), (14, -1)],
    [(33, 1), (18, 1), (10, 1)],
    [(34, -1), (30, -1), (32, -1), (11, 1), (18, 1), (10, 1)],
    [(85, 1), (63, 1), (12, -1), (14, -1)],
    [(30, -1), (32, -1), (11, 1), (18, 1), (10, 1)],
    [(29, 1), (33, 1), (18, 1), (10, 1)],
    [(57, -1), (20, 1), (22, 1)],
    [(41, 1), (19, -1), (26, -1), (10, 1)],
    [(59, 1), (45, -1), (55, 1), (22, 1)],
    [(70, 1), (24, 1), (20, 1), (22, 1)],
    [(43, 1), (39, 1), (41, 1), (19, -1), (26, -1), (10, 1)],
    [(42, -1), (26, -1), (10, 1)],
    [(80, -1), (57, -1), (20, 1), (22, 1)],
    [(38, -1), (42, -1), (26, -1), (10, 1)],
    [(39, 1), (41, 1), (19, -1), (26, -1), (10, 1)],
    [(54, -1), (57, -1), (20, 1), (22, 1)],
    [(45, -1), (55, 1), (22, 1)],
    [(82, 1), (41, 1), (19, -1), (26, -1), (10, 1)],
    [(60, 1), (63, 1), (12, -1), (14, -1)],
    [(87, -1), (32, -1), (11, 1), (18, 1), (10, 1)],
    [(46, 1), (61, -1), (14, -1)],
    [(86, -1), (60, 1), (63, 1), (12, -1), (14, -1)],
    [(53, 1), (46, 1), (61, -1), (14, -1)],
    [(52, -1), (45, -1), (55, 1), (22, 1)],
    [(88, 1), (30, -1), (32, -1), (11, 1), (18, 1), (10, 1)],
    [(77, 1), (38, -1), (42, -1), (26, -1), (10, 1)],
    [(78, -1), (29, 1), (33, 1), (18, 1), (10, 1)]]
  vertDeg := ![10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5]
  linkRank := ![![0, 0, 4, 0, 0, 2, 8, 6, 0, 0, 0, 0, 0, 5, 9, 0, 0, 7, 3, 1, 0, 0, 0, 0],
    ![0, 0, 6, 8, 0, 0, 0, 4, 2, 0, 0, 0, 5, 0, 1, 3, 0, 0, 0, 9, 7, 0, 0, 0],
    ![0, 4, 0, 0, 2, 0, 6, 0, 8, 0, 0, 0, 5, 9, 0, 0, 7, 0, 1, 0, 3, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0, 0, 4, 6, 2, 0, 8, 0, 5, 0, 0, 0, 0, 0, 9, 1, 7, 0, 3],
    ![0, 0, 0, 0, 0, 0, 6, 0, 4, 8, 2, 0, 0, 0, 5, 0, 0, 0, 1, 0, 9, 3, 7, 0],
    ![0, 0, 0, 0, 0, 0, 4, 6, 0, 0, 8, 2, 5, 0, 0, 0, 0, 0, 9, 1, 0, 0, 3, 7],
    ![0, 0, 4, 0, 8, 6, 0, 0, 0, 0, 2, 0, 5, 0, 9, 0, 3, 1, 0, 0, 0, 0, 7, 0],
    ![0, 6, 0, 2, 0, 4, 0, 0, 0, 0, 0, 8, 5, 1, 0, 7, 0, 9, 0, 0, 0, 0, 0, 3],
    ![0, 0, 6, 4, 2, 0, 0, 0, 0, 8, 0, 0, 0, 5, 1, 9, 7, 0, 0, 0, 0, 3, 0, 0],
    ![0, 0, 0, 0, 2, 0, 0, 0, 6, 0, 8, 4, 0, 0, 0, 5, 7, 0, 0, 0, 1, 0, 3, 9],
    ![0, 0, 0, 0, 0, 2, 6, 0, 0, 4, 0, 8, 0, 0, 0, 0, 5, 7, 1, 0, 0, 9, 0, 3],
    ![0, 0, 0, 0, 0, 8, 0, 4, 0, 6, 2, 0, 0, 0, 0, 5, 0, 3, 0, 9, 0, 1, 7, 0],
    ![0, 0, 4, 0, 0, 2, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 0, 1, 3, 0, 0, 0, 4, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 4, 0, 0, 2, 0, 1, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0, 0, 4, 1, 2, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0, 1, 0, 4, 3, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0, 4, 1, 0, 0, 3, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 0, 4, 0, 3, 1, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 1, 0, 2, 0, 4, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 0, 1, 4, 2, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 0, 0, 0, 2, 0, 0, 0, 1, 0, 3, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 2, 1, 0, 0, 4, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 3, 0, 4, 0, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]]
  oppPos := ![![0, 19, 13, 0, 0, 18, 14, 17, 0, 0, 0, 0, 0, 7, 1, 0, 0, 6, 2, 5, 0, 0, 0, 0],
    ![14, 0, 20, 19, 0, 0, 0, 12, 15, 0, 0, 0, 2, 0, 8, 7, 0, 0, 0, 0, 3, 0, 0, 0],
    ![18, 12, 0, 0, 20, 0, 16, 0, 13, 0, 0, 0, 6, 0, 0, 0, 8, 0, 4, 0, 1, 0, 0, 0],
    ![0, 20, 0, 0, 0, 0, 0, 13, 21, 23, 0, 19, 0, 8, 0, 0, 0, 0, 0, 1, 9, 11, 0, 7],
    ![0, 0, 18, 0, 0, 0, 22, 0, 14, 20, 21, 0, 0, 0, 6, 0, 0, 0, 10, 0, 2, 8, 9, 0],
    ![19, 0, 0, 0, 0, 0, 12, 23, 0, 0, 18, 22, 7, 0, 0, 0, 0, 0, 0, 11, 0, 0, 6, 10],
    ![17, 0, 12, 0, 14, 22, 0, 0, 0, 0, 16, 0, 5, 0, 0, 0, 2, 10, 0, 0, 0, 0, 4, 0],
    ![13, 15, 0, 23, 0, 12, 0, 0, 0, 0, 0, 17, 1, 3, 0, 11, 0, 0, 0, 0, 0, 0, 0, 5],
    ![0, 14, 16, 13, 21, 0, 0, 0, 0, 15, 0, 0, 0, 2, 4, 1, 9, 0, 0, 0, 0, 3, 0, 0],
    ![0, 0, 0, 20, 22, 0, 0, 0, 16, 0, 23, 15, 0, 0, 0, 8, 10, 0, 0, 0, 4, 0, 11, 3],
    ![0, 0, 0, 0, 18, 23, 17, 0, 0, 16, 0, 21, 0, 0, 0, 0, 6, 11, 5, 0, 0, 4, 0, 9],
    ![0, 0, 0, 21, 0, 19, 0, 15, 0, 22, 17, 0, 0, 0, 0, 9, 0, 7, 0, 3, 0, 10, 5, 0],
    ![0, 7, 1, 0, 0, 6, 2, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![2, 0, 8, 7, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![6, 0, 0, 0, 8, 0, 4, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 8, 0, 0, 0, 0, 0, 1, 9, 11, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 0, 6, 0, 0, 0, 10, 0, 2, 8, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![7, 0, 0, 0, 0, 0, 0, 11, 0, 0, 6, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![5, 0, 0, 0, 2, 10, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![1, 3, 0, 11, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 2, 4, 1, 9, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 0, 0, 8, 10, 0, 0, 0, 4, 0, 11, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 0, 0, 0, 6, 11, 5, 0, 0, 4, 0, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 0, 0, 9, 0, 7, 0, 3, 0, 10, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]]
  isAdj := ![![false, true, true, false, false, true, true, true, false, false, false, false, false, true, true, false, false, true, true, true, false, false, false, false],
    ![true, false, true, true, false, false, false, true, true, false, false, false, true, false, true, true, false, false, false, true, true, false, false, false],
    ![true, true, false, false, true, false, true, false, true, false, false, false, true, true, false, false, true, false, true, false, true, false, false, false],
    ![false, true, false, false, false, false, false, true, true, true, false, true, false, true, false, false, false, false, false, true, true, true, false, true],
    ![false, false, true, false, false, false, true, false, true, true, true, false, false, false, true, false, false, false, true, false, true, true, true, false],
    ![true, false, false, false, false, false, true, true, false, false, true, true, true, false, false, false, false, false, true, true, false, false, true, true],
    ![true, false, true, false, true, true, false, false, false, false, true, false, true, false, true, false, true, true, false, false, false, false, true, false],
    ![true, true, false, true, false, true, false, false, false, false, false, true, true, true, false, true, false, true, false, false, false, false, false, true],
    ![false, true, true, true, true, false, false, false, false, true, false, false, false, true, true, true, true, false, false, false, false, true, false, false],
    ![false, false, false, true, true, false, false, false, true, false, true, true, false, false, false, true, true, false, false, false, true, false, true, true],
    ![false, false, false, false, true, true, true, false, false, true, false, true, false, false, false, false, true, true, true, false, false, true, false, true],
    ![false, false, false, true, false, true, false, true, false, true, true, false, false, false, false, true, false, true, false, true, false, true, true, false],
    ![false, true, true, false, false, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false],
    ![true, false, true, true, false, false, false, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false],
    ![true, true, false, false, true, false, true, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false],
    ![false, true, false, false, false, false, false, true, true, true, false, true, false, false, false, false, false, false, false, false, false, false, false, false],
    ![false, false, true, false, false, false, true, false, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false],
    ![true, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false, false, false],
    ![true, false, true, false, true, true, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false],
    ![true, true, false, true, false, true, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false],
    ![false, true, true, true, true, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false],
    ![false, false, false, true, true, false, false, false, true, false, true, true, false, false, false, false, false, false, false, false, false, false, false, false],
    ![false, false, false, false, true, true, true, false, false, true, false, true, false, false, false, false, false, false, false, false, false, false, false, false],
    ![false, false, false, true, false, true, false, true, false, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false]]
  faceChernInt := ![0, 1, 1, 0, 0, 1, -1, 0, 1, 0, 0, 1, -1, 0, 1, 0, -1, 0, 0, 0, 1, -1, 0, 1, -1, -1, 0, 0, 0, 1, -1, 0, 1, 0, -1, 0, 0, 0, 1, 0, -1, 0, -1, -1, 0, -1, 0, 1, -1, -1, 0, 0, -1, 0, -1, -1, 0, 0, -1, 0]
  scale := 90

theorem bring_faces_eq : ∀ f : Fin 60,
    QOU.Brings.LiftedTriangulation.triangles.getD f.val [] =
      [(bring.fA f).val, (bring.fB f).val, (bring.fC f).val] := by
  decide +kernel

theorem bring_cert : ∀ f g : Fin 60,
    bring.colSum f g = (if f = g then 1 else 0) - (if f = 0 then 1 else 0) := by
  decide +kernel

theorem bring_colD : ∀ e : Fin 90, ∑ f, bring.D f e = 0 := by
  decide +kernel

theorem bring_edge_ne : ∀ e : Fin 90, bring.eA e ≠ bring.eB e := by
  decide +kernel

theorem bring_side_sq : ∀ f : Fin 60, (∑ e, bring.inc (bring.fA f) (bring.fB f) e ^ 2) = 1 ∧
    (∑ e, bring.inc (bring.fB f) (bring.fC f) e ^ 2) = 1 ∧
    (∑ e, bring.inc (bring.fA f) (bring.fC f) e ^ 2) = 1 := by
  decide +kernel

theorem bring_face_distinct : ∀ f : Fin 60, bring.fA f ≠ bring.fB f ∧ bring.fB f ≠ bring.fC f ∧ bring.fA f ≠ bring.fC f := by
  decide +kernel

theorem bring_face0_unique : ∀ h : Fin 60, h ≠ 0 →
    ¬ (bring.fA 0 ∈ bring.face h ∧ bring.fB 0 ∈ bring.face h ∧ bring.fC 0 ∈ bring.face h) := by
  decide +kernel

theorem bring_isAdj_ne : ∀ u v : Fin 24, bring.isAdj u v = true → u ≠ v := by
  decide +kernel

theorem bring_isAdj_symm : ∀ u v : Fin 24, bring.isAdj v u = bring.isAdj u v := by
  decide +kernel

theorem bring_edgeBase90_self : ∀ u : Fin 24, bring.scaledEdgeBase u u = 0 := by
  decide +kernel

theorem bring_edgeBase90_antisymm : ∀ u v : Fin 24, bring.scaledEdgeBase v u = - bring.scaledEdgeBase u v := by
  decide +kernel

theorem bring_face_opp_props : ∀ f : Fin 60,
    bring.isAdj (bring.fA f) (bring.fB f) = true ∧ bring.isAdj (bring.fB f) (bring.fC f) = true ∧
    bring.isAdj (bring.fA f) (bring.fC f) = true ∧
    bring.oppPos (bring.fA f) (bring.fB f) = bring.fC f ∧
    bring.oppPos (bring.fB f) (bring.fA f) ∉ bring.face f ∧
    bring.oppPos (bring.fB f) (bring.fC f) = bring.fA f ∧
    bring.oppPos (bring.fC f) (bring.fB f) ∉ bring.face f ∧
    bring.oppPos (bring.fC f) (bring.fA f) = bring.fB f ∧
    bring.oppPos (bring.fA f) (bring.fC f) ∉ bring.face f := by
  decide +kernel

theorem bring_face_unique_of_subset : ∀ f g : Fin 60, bring.face f ⊆ bring.face g → f = g := by
  decide +kernel

theorem bring_face_gauss_bonnet_90 : ∀ f : Fin 60,
    (bring.scaledEdgeBase (bring.fA f) (bring.fB f) + bring.scaledEdgeBase (bring.fB f) (bring.fC f) -
        bring.scaledEdgeBase (bring.fA f) (bring.fC f)) +
      bring.scaledConeDefect (bring.fA f) + bring.scaledConeDefect (bring.fB f) +
      bring.scaledConeDefect (bring.fC f) = 90 * bring.faceChernInt f := by
  decide +kernel

/-- `bring` satisfies every condition of `TriSurface.Valid`. -/
instance bring_valid : bring.Valid :=
  ⟨by decide, bring_cert, bring_colD, bring_edge_ne, bring_side_sq, bring_face_distinct, bring_face0_unique,
    bring_isAdj_ne, bring_isAdj_symm, bring_edgeBase90_self, bring_edgeBase90_antisymm,
    bring_face_opp_props, bring_face_unique_of_subset, bring_face_gauss_bonnet_90⟩

/-- **Global discrete Gauss–Bonnet.** `Σ_f faceChernInt f = −6 = 24 − 90 + 60`. -/
theorem bring_sum_faceChernInt : (∑ f : Fin 60, bring.faceChernInt f) = (24 : ℤ) - 90 + 60 := by
  decide +kernel

theorem bring_sum_coneDefect90_eq_euler :
    (∑ f : Fin 60, (bring.scaledConeDefect (bring.fA f) + bring.scaledConeDefect (bring.fB f) +
      bring.scaledConeDefect (bring.fC f))) = 90 * ((24 : ℤ) - 90 + 60) := by
  decide +kernel

/-- **The face count.** Over the nonempty vertex sets that lie in a triangle (the 24 vertices,
the 90 edges and the 60 triangles), `Σ (-1)^{|T|+1} = 24 − 90 + 60 = −6`. -/
theorem bring_face_count :
    ∑ T ∈ ((Finset.univ.image bring.face).biUnion Finset.powerset).filter Finset.Nonempty,
      ((-1 : ℤ) ^ (T.card + 1)) = -6 := by
  decide +kernel

end CentralExtension.Cech.Bring
