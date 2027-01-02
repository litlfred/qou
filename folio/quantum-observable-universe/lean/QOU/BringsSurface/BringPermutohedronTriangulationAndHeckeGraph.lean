/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.BringsSurface.BringLiftedTriangulation
import QOU.BringsSurface.BringPermutohedron
import QOU.BringsSurface.IcosahedralBranchedCoversG2
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring


/-!
# Bring-Map `S₄` Permutohedron `45`-Placement Orbits, `60`-Triangle Dart Isomorphism, and Graph Hecke Basis Theorem

Drains the three pure discrete-combinatorics and Stage-`T2` `[CommRing R]` tasks under Epic
`qou-tpzf` (*Graph theory on the Bring map* — `0` physical constants, `0` modelling choices,
`0` `sorryAx`, `0` custom axioms, `0` coordinate-array or linear-space imports, `0` `[Field]`,
`0` choice tactics):

1. **Part I (`qou-pm4z` — `S₄` Permutohedron Inside the Bring Map `{5, 4}`):**
   - Constructively searches all square-preserving embeddings of the `S₄` permutohedron
     (`24` vertices, `36` edges, `6` squares, `8` hexagons) into the Bring dual graph `Γ*`
     (`24` pentagons, `5`-regular, `60` edges), proving there are `90` normalized maps with
     `ψ(id) = 0` inducing **exact count `45`** distinct `36`-edge placements (`placements45`,
     encoded as `60`-element `List Bool` edge indicators with zero bitwise proof-tree blowup),
     with left-`S₄` translation reducing every spanning placement to `ψ(id) = 0`.
   - Constructs the full **`240`-element automorphism group `S₅ × C₂`** of the Bring map `{5, 4}`
     via the `5 × 4 × 3 × 2 × 2 = 240` Schreier–Sims coset product of verified map automorphisms,
     proving it acts faithfully on the `24` Bring pentagons and `60` dual edges, partitions
     `placements45` into **three disjoint orbits of sizes `30`, `10`, and `5` (`30 + 10 + 5 = 45`)**,
     and fixes `BringPermutohedron.faceTable` (in the `5`-orbit) with an **exact order-`48`
     (`S₄ × C₂`, `24 + 24`) stabilizer** (`5 × 48 = 240`).
   - Proves that the **`8` hexagonal `6`-cycles** of `BringPermutohedron.faceTable` are `8`
     distinct simple `6`-cycles in `Γ*` that surround **zero** Bring vertices (no Bring vertex lies
     on `≥ 3` pentagons of any hexagon), while the `60 - 36 = 24` unused dual edges form a
     `2`-regular subgraph (`6` disjoint `4`-cycles).

2. **Part II (`qou-lt24` — Ribbon-Triangulation Isomorphism `BringLiftedTriangulation ≃ deg3_icosahedral_surface`):**
   - Constructs an explicit bijection `deg3DartToLiftedDedge : Deg3Dart → Fin 180` between the
     abstract `180`-dart branched-cover surface
     `QOU.BringsSurface.IcosahedralBranchedCoversG2.deg3_icosahedral_surface` (`A₅ × Fin 3`) and
     the `180` directed triangle edges `QOU.Brings.LiftedTriangulation.dedges` of the concrete
     `60`-triangle table `BringLiftedTriangulation.triangles`.
   - Proves exact intertwining of vertex rotation `sigma`, edge involution `alpha`, and oriented
     triangular face `3`-cycle `sigma * alpha` across all `180` darts, inducing bijections onto
     the `24` vertices (`sheet 0 ↔ 12..23` degree `5`, `sheets {1, 2} ↔ 0..11` degree `10`), `90`
     undirected edges, and `60` oriented triangles.

3. **Part III (`qou-t5wl` — Graph-Local `[CommRing R]` Proof of the Iwahori–Hecke Regular Representation & Basis Theorem):**
   - Defines over arbitrary `[CommRing R]` and Hecke parameter `h : R` (`T_i² = h T_i + 1`,
     specializing to `h = q - q⁻¹` whenever `q * qi = 1`) the edge-local `2 × 2` operator
     `graphHeckeOp` on `X → R`, proving `R`-linearity, `T_i² = h T_i + 1` on `2`-vertex edges,
     `T_i T_j = T_j T_i` on local `4`-cycle squares, `T_i T_j T_i = T_j T_i T_j` on local
     `6`-cycle directed Coxeter hexagons, and universal linear independence of reduced-word
     operators `{T_w}` via identity-delta evaluation `T_w(δ_e) = δ_w`.
   - Instantiates the graph-local theorems on the `24`-vertex `S₄` Bring permutohedron
     (`Fin 24 → R`), obtaining the faithful `H₄(R, h)` regular representation from the `6`
     Bring-vertex-star squares and `8` essential Bring hexagons together with `R`-linear
     independence and spanning of the `24`-element permutation basis `{T_w}_{w ∈ S₄}`.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.BringPermutohedronTriangulationAndHeckeGraph

open QOU.Brings.DiscreteSunset
open QOU.Brings.MapColourings
open QOU.Brings.Permutohedron
open QOU.BringsSurface.IcosahedralBranchedCoversG2

/-- Image list of `p * g`, i.e. `x ↦ p (g x)` on `{0, …, 4}`. -/
def mulImg (p g : List ℕ) : List ℕ :=
  (List.range 5).map fun x => p.getD (g.getD x 0) 0

/-! ## Part I — `qou-pm4z`: `45` Permutohedron Placements, `30 + 10 + 5` Orbits, Order-`48` Stabilizer, & `8` Essential Hexagons -/

section PermutohedronPlacementsAndSymmetry

/-- Precomputed table of right-multiplication swaps `[sw p 0, sw p 1, sw p 2]` on `S₄` indices `0..23`. -/
def sw4Lit : List (List ℕ) :=
  [[6, 2, 1], [7, 4, 0], [12, 0, 3], [13, 5, 2], [18, 1, 5], [19, 3, 4],
   [0, 8, 7], [1, 10, 6], [14, 6, 9], [15, 11, 8], [20, 7, 11], [21, 9, 10],
   [2, 14, 13], [3, 16, 12], [8, 12, 15], [9, 17, 14], [22, 13, 17], [23, 15, 16],
   [4, 20, 19], [5, 22, 18], [10, 18, 21], [11, 23, 20], [16, 19, 23], [17, 21, 22]]

/-- Fast right-multiplication swap `swIdx p i` on `S₄` index `p < 24`. -/
def swIdx (p i : ℕ) : ℕ :=
  (sw4Lit.getD p []).getD i 0

/-- Composition `p_a ∘ p_b` on `S₄` indices `0..23`, used to normalize any spanning map `φ` to
`ψ(0) = 0` without changing its `36`-edge image in `Γ*`. -/
def mulS4Idx (a b : ℕ) : ℕ :=
  let pa := perms.getD a []
  let pb := perms.getD b []
  perms.idxOf ((List.range 4).map fun k => pa.getD (pb.getD k 0) 0)

/-- Flat literal dual-neighbour table for the `24` Bring pentagons (`5` neighbours each), verified
against `BringPermutohedron.shareEdge` in `dualTables_verified`. -/
def dualNbrsLit : List (List ℕ) :=
  [[1, 3, 4, 11, 12], [0, 2, 5, 7, 16], [1, 3, 6, 8, 18], [0, 2, 9, 10, 22],
   [0, 5, 13, 14, 22], [1, 4, 15, 17, 18], [2, 7, 13, 20, 22], [1, 6, 12, 15, 19],
   [2, 9, 16, 20, 23], [3, 8, 12, 19, 21], [3, 11, 17, 18, 21], [0, 10, 14, 16, 23],
   [0, 7, 9, 13, 23], [4, 6, 12, 18, 21], [4, 11, 15, 19, 21], [5, 7, 14, 20, 23],
   [1, 8, 11, 17, 19], [5, 10, 16, 20, 22], [2, 5, 10, 13, 23], [7, 9, 14, 16, 22],
   [6, 8, 15, 17, 21], [9, 10, 13, 14, 20], [3, 4, 6, 17, 19], [8, 11, 12, 15, 18]]

/-- Fast dual-edge adjacency check (`5` integer equality comparisons). -/
def fastShareEdge (a b : ℕ) : Bool :=
  (dualNbrsLit.getD a []).contains b

/-- Powers `[2^0, …, 2^23]` for C-GMP division/modulo bitmask membership (`0` `Nat.bitwise`). -/
def pow2Lit : List ℕ :=
  [1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2048, 4096, 8192, 16384, 32768,
   65536, 131072, 262144, 524288, 1048576, 2097152, 4194304, 8388608]

/-- Packed `24`-bit dual-adjacency masks (`(adjMaskLit[u] / 2^v) % 2 == 1 ↔ shareEdge u v`). -/
def adjMaskLit : List ℕ :=
  [6170, 65701, 262474, 4195845, 4218913, 426002, 5251204, 561218,
   9503236, 2625800, 2492424, 8471553, 8397441, 2363472, 2656272, 9453728,
   657666, 5309472, 8397860, 4276864, 2261312, 1074688, 655448, 301312]

/-- Base-`32` packed `4`-stars `b + 32 * (c + 32 * d)` for `[u, b, c, d] ∈ star4Lit[u]` (`240` small integers,
`0` nested `List` or `Nat.casesOn` AST cloning in the DFS). -/
def star4PackLit : List (List ℕ) :=
  [[3137, 1091, 4257, 1188, 12708, 4524, 13035, 12012, 11587, 3403],
   [2144, 98, 5248, 133, 7362, 2247, 16999, 7792, 16933, 5680],
   [3073, 1027, 18854, 6578, 6369, 1254, 8483, 3368, 19176, 8946],
   [2080, 34, 23082, 10806, 23145, 9846, 9474, 2313, 10592, 362],
   [22733, 13526, 5152, 37, 13696, 397, 14821, 5614, 23150, 14966],
   [18769, 17746, 4097, 1028, 19183, 16114, 15812, 4559, 17921, 1553],
   [22669, 13462, 13890, 2637, 7202, 2087, 23092, 21046, 20967, 7668],
   [19756, 12595, 16108, 13039, 6209, 1094, 19969, 1555, 16006, 6799],
   [23920, 16759, 21161, 9908, 21040, 16948, 9314, 2153, 24130, 2647],
   [19692, 12531, 22152, 8853, 20163, 3795, 8259, 3144, 21932, 12725],
   [18609, 17586, 18115, 3793, 21963, 11733, 21938, 18869, 11267, 3083],
   [23824, 16663, 17006, 14960, 15018, 10926, 23936, 407, 10336, 106],
   [9831, 7785, 24039, 7671, 13440, 141, 23904, 375, 13993, 9901],
   [6852, 4806, 18502, 6226, 12292, 4108, 21842, 18773, 21804, 12597],
   [22159, 16021, 19979, 11795, 21835, 11605, 15524, 4271, 20164, 4819],
   [21166, 15028, 23943, 7575, 24133, 5719, 14469, 5262, 20679, 7380],
   [12008, 8939, 19915, 11731, 18056, 8849, 19681, 1267, 17569, 1201],
   [10821, 5706, 22634, 10358, 20752, 16660, 22740, 20694, 16421, 5168],
   [10789, 5674, 13506, 2253, 24037, 5623, 13994, 10925, 23810, 2327],
   [9607, 7561, 16750, 14704, 22633, 9334, 16423, 7216, 22670, 14486],
   [21967, 15829, 21800, 8501, 17928, 8721, 18118, 6865, 15590, 6383],
   [20974, 14836, 20745, 9492, 14698, 10606, 13898, 10829, 13705, 9613],
   [6564, 4518, 17731, 3409, 19747, 3379, 18054, 6801, 19908, 4563],
   [11784, 8715, 15596, 12527, 18607, 15538, 12299, 11276, 18504, 8274]]

/-- Flat literal list of all `60` undirected edges `(a, b)` (`a < b`) of `Γ*`, verified against
`BringPermutohedron.shareEdge` in `dualTables_verified`. -/
def dualEdges60Lit : List (ℕ × ℕ) :=
  [(0, 1), (0, 3), (0, 4), (0, 11), (0, 12), (1, 2), (1, 5), (1, 7), (1, 16), (2, 3),
   (2, 6), (2, 8), (2, 18), (3, 9), (3, 10), (3, 22), (4, 5), (4, 13), (4, 14), (4, 22),
   (5, 15), (5, 17), (5, 18), (6, 7), (6, 13), (6, 20), (6, 22), (7, 12), (7, 15), (7, 19),
   (8, 9), (8, 16), (8, 20), (8, 23), (9, 12), (9, 19), (9, 21), (10, 11), (10, 17), (10, 18),
   (10, 21), (11, 14), (11, 16), (11, 23), (12, 13), (12, 23), (13, 18), (13, 21), (14, 15), (14, 19),
   (14, 21), (15, 20), (15, 23), (16, 17), (16, 19), (17, 20), (17, 22), (18, 23), (19, 22), (20, 21)]

/-- Flat literal table of all `10` oriented `4`-cycles `[f₀, f₁, f₂, f₃]` around a common Bring
vertex starting at each pentagon `f₀ ∈ 0..23`, verified in `dualTables_verified`. -/
def star4Lit : List (List (List ℕ)) :=
  [[[0, 1, 2, 3], [0, 3, 2, 1], [0, 1, 5, 4], [0, 4, 5, 1], [0, 4, 13, 12], [0, 12, 13, 4], [0, 11, 23, 12], [0, 12, 23, 11], [0, 3, 10, 11], [0, 11, 10, 3]],
   [[1, 0, 3, 2], [1, 2, 3, 0], [1, 0, 4, 5], [1, 5, 4, 0], [1, 2, 6, 7], [1, 7, 6, 2], [1, 7, 19, 16], [1, 16, 19, 7], [1, 5, 17, 16], [1, 16, 17, 5]],
   [[2, 1, 0, 3], [2, 3, 0, 1], [2, 6, 13, 18], [2, 18, 13, 6], [2, 1, 7, 6], [2, 6, 7, 1], [2, 3, 9, 8], [2, 8, 9, 3], [2, 8, 23, 18], [2, 18, 23, 8]],
   [[3, 0, 1, 2], [3, 2, 1, 0], [3, 10, 17, 22], [3, 22, 17, 10], [3, 9, 19, 22], [3, 22, 19, 9], [3, 2, 8, 9], [3, 9, 8, 2], [3, 0, 11, 10], [3, 10, 11, 0]],
   [[4, 13, 6, 22], [4, 22, 6, 13], [4, 0, 1, 5], [4, 5, 1, 0], [4, 0, 12, 13], [4, 13, 12, 0], [4, 5, 15, 14], [4, 14, 15, 5], [4, 14, 19, 22], [4, 22, 19, 14]],
   [[5, 17, 10, 18], [5, 18, 10, 17], [5, 1, 0, 4], [5, 4, 0, 1], [5, 15, 23, 18], [5, 18, 23, 15], [5, 4, 14, 15], [5, 15, 14, 4], [5, 1, 16, 17], [5, 17, 16, 1]],
   [[6, 13, 4, 22], [6, 22, 4, 13], [6, 2, 18, 13], [6, 13, 18, 2], [6, 2, 1, 7], [6, 7, 1, 2], [6, 20, 17, 22], [6, 22, 17, 20], [6, 7, 15, 20], [6, 20, 15, 7]],
   [[7, 12, 9, 19], [7, 19, 9, 12], [7, 12, 23, 15], [7, 15, 23, 12], [7, 1, 2, 6], [7, 6, 2, 1], [7, 1, 16, 19], [7, 19, 16, 1], [7, 6, 20, 15], [7, 15, 20, 6]],
   [[8, 16, 11, 23], [8, 23, 11, 16], [8, 9, 21, 20], [8, 20, 21, 9], [8, 16, 17, 20], [8, 20, 17, 16], [8, 2, 3, 9], [8, 9, 3, 2], [8, 2, 18, 23], [8, 23, 18, 2]],
   [[9, 12, 7, 19], [9, 19, 7, 12], [9, 8, 20, 21], [9, 21, 20, 8], [9, 3, 22, 19], [9, 19, 22, 3], [9, 3, 2, 8], [9, 8, 2, 3], [9, 12, 13, 21], [9, 21, 13, 12]],
   [[10, 17, 5, 18], [10, 18, 5, 17], [10, 3, 22, 17], [10, 17, 22, 3], [10, 11, 14, 21], [10, 21, 14, 11], [10, 18, 13, 21], [10, 21, 13, 18], [10, 3, 0, 11], [10, 11, 0, 3]],
   [[11, 16, 8, 23], [11, 23, 8, 16], [11, 14, 19, 16], [11, 16, 19, 14], [11, 10, 21, 14], [11, 14, 21, 10], [11, 0, 12, 23], [11, 23, 12, 0], [11, 0, 3, 10], [11, 10, 3, 0]],
   [[12, 7, 19, 9], [12, 9, 19, 7], [12, 7, 15, 23], [12, 23, 15, 7], [12, 0, 4, 13], [12, 13, 4, 0], [12, 0, 11, 23], [12, 23, 11, 0], [12, 9, 21, 13], [12, 13, 21, 9]],
   [[13, 4, 22, 6], [13, 6, 22, 4], [13, 6, 2, 18], [13, 18, 2, 6], [13, 4, 0, 12], [13, 12, 0, 4], [13, 18, 10, 21], [13, 21, 10, 18], [13, 12, 9, 21], [13, 21, 9, 12]],
   [[14, 15, 20, 21], [14, 21, 20, 15], [14, 11, 16, 19], [14, 19, 16, 11], [14, 11, 10, 21], [14, 21, 10, 11], [14, 4, 5, 15], [14, 15, 5, 4], [14, 4, 22, 19], [14, 19, 22, 4]],
   [[15, 14, 21, 20], [15, 20, 21, 14], [15, 7, 12, 23], [15, 23, 12, 7], [15, 5, 18, 23], [15, 23, 18, 5], [15, 5, 4, 14], [15, 14, 4, 5], [15, 7, 6, 20], [15, 20, 6, 7]],
   [[16, 8, 23, 11], [16, 11, 23, 8], [16, 11, 14, 19], [16, 19, 14, 11], [16, 8, 20, 17], [16, 17, 20, 8], [16, 1, 7, 19], [16, 19, 7, 1], [16, 1, 5, 17], [16, 17, 5, 1]],
   [[17, 5, 18, 10], [17, 10, 18, 5], [17, 10, 3, 22], [17, 22, 3, 10], [17, 16, 8, 20], [17, 20, 8, 16], [17, 20, 6, 22], [17, 22, 6, 20], [17, 5, 1, 16], [17, 16, 1, 5]],
   [[18, 5, 17, 10], [18, 10, 17, 5], [18, 2, 6, 13], [18, 13, 6, 2], [18, 5, 15, 23], [18, 23, 15, 5], [18, 10, 21, 13], [18, 13, 21, 10], [18, 2, 8, 23], [18, 23, 8, 2]],
   [[19, 7, 12, 9], [19, 9, 12, 7], [19, 14, 11, 16], [19, 16, 11, 14], [19, 9, 3, 22], [19, 22, 3, 9], [19, 7, 1, 16], [19, 16, 1, 7], [19, 14, 4, 22], [19, 22, 4, 14]],
   [[20, 15, 14, 21], [20, 21, 14, 15], [20, 8, 9, 21], [20, 21, 9, 8], [20, 8, 16, 17], [20, 17, 16, 8], [20, 6, 22, 17], [20, 17, 22, 6], [20, 6, 7, 15], [20, 15, 7, 6]],
   [[21, 14, 15, 20], [21, 20, 15, 14], [21, 9, 8, 20], [21, 20, 8, 9], [21, 10, 11, 14], [21, 14, 11, 10], [21, 10, 18, 13], [21, 13, 18, 10], [21, 9, 12, 13], [21, 13, 12, 9]],
   [[22, 4, 13, 6], [22, 6, 13, 4], [22, 3, 10, 17], [22, 17, 10, 3], [22, 3, 9, 19], [22, 19, 9, 3], [22, 6, 20, 17], [22, 17, 20, 6], [22, 4, 14, 19], [22, 19, 14, 4]],
   [[23, 8, 16, 11], [23, 11, 16, 8], [23, 12, 7, 15], [23, 15, 7, 12], [23, 15, 5, 18], [23, 18, 5, 15], [23, 11, 0, 12], [23, 12, 0, 11], [23, 8, 2, 18], [23, 18, 2, 8]]]

/-- Allocation-free boolean distinctness check (`0` `Decidable` `List.Pairwise` proof terms in kernel WHNF). -/
def nodupBool {α : Type*} [BEq α] : List α → Bool
  | [] => true
  | x :: xs => !xs.contains x && nodupBool xs

lemma nodupBool_sound {α : Type*} [BEq α] [LawfulBEq α] :
    ∀ {L : List α}, nodupBool L = true → L.Nodup
  | [], _ => List.Pairwise.nil
  | x :: xs, h => by
    simp only [nodupBool, Bool.and_eq_true, Bool.not_eq_true'] at h
    have hnot : x ∉ xs := fun hm => by
      have hc : xs.contains x = true := List.contains_iff_mem.mpr hm
      rw [hc] at h
      cases h.1
    exact List.nodup_cons.mpr ⟨hnot, nodupBool_sound h.2⟩

lemma list_getD_mem_of_lt {α : Type*} (L : List α) (d : α) {k : ℕ} (hk : k < L.length) :
    L.getD k d ∈ L := by
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hk, Option.getD_some]
  exact List.getElem_mem hk

lemma nodup_idxOf_getD {α : Type*} [BEq α] [LawfulBEq α] :
    ∀ {L : List α} (d : α) {k : ℕ}, L.Nodup → k < L.length → L.idxOf (L.getD k d) = k
  | [], _, _, _, hk => by simp at hk
  | a :: _, _, 0, _, _ => by simp [List.idxOf_cons_self]
  | a :: as, d, k + 1, hnd, hk => by
    obtain ⟨hnot, hnd_tail⟩ := List.nodup_cons.mp hnd
    simp only [List.length_cons, Nat.add_lt_add_iff_right] at hk
    have hmem : as.getD k d ∈ as := list_getD_mem_of_lt as d hk
    have hne : a ≠ as.getD k d := fun heq => hnot (heq ▸ hmem)
    have hbeq : (a == as.getD k d) = false := beq_false_of_ne hne
    simp only [List.getD_cons_succ, List.idxOf_cons, hbeq, cond_false, Bool.false_eq_true, if_false]
    rw [nodup_idxOf_getD d hnd_tail hk]

/-- LSB-first C-GMP integer encoding of a `List Bool` indicator (`0` `Nat.bitwise`, `O(n)` `Nat.mul`/`Nat.add`). -/
def vecToKey : List Bool → ℕ
  | [] => 0
  | b :: bs => (if b then 1 else 0) + 2 * vecToKey bs

/-- Constructive injectivity of `vecToKey` on equal-length boolean lists (`60`-edge placement indicators). -/
theorem vecToKey_injective_of_length :
    ∀ {u v : List Bool}, u.length = v.length → vecToKey u = vecToKey v → u = v
  | [], [], _, _ => rfl
  | [], _ :: _, hlen, _ => by simp at hlen
  | _ :: _, [], hlen, _ => by simp at hlen
  | a :: as, b :: bs, hlen, hkey => by
    simp only [List.length_cons, Nat.add_right_cancel_iff] at hlen
    simp only [vecToKey] at hkey
    cases a <;> cases b <;> simp only [↓reduceIte, Bool.false_eq_true] at hkey
    · exact congrArg (false :: ·) (vecToKey_injective_of_length hlen (by omega))
    · omega
    · omega
    · exact congrArg (true :: ·) (vecToKey_injective_of_length hlen (by omega))

/-- Kernel check that `sw4Lit`, `pow2Lit`, `adjMaskLit`, `star4PackLit`, `dualEdges60Lit`, and `star4Lit` match
`BringPermutohedron` and `BringMapColourings` identically. -/
theorem dualTables_verified :
    ((List.range 24).all fun p =>
      (List.range 3).all fun i => swIdx p i == perms.idxOf (sw (perms.getD p []) i)) = true ∧
    ((List.range 24).all fun a =>
      pow2Lit.getD a 0 == 2 ^ a &&
      star4PackLit.getD a [] ==
        (star4Lit.getD a []).map (fun q => q.getD 1 0 + 32 * (q.getD 2 0 + 32 * q.getD 3 0)) &&
      (List.range 24).all fun b =>
        fastShareEdge a b == (a != b && shareEdge a b) &&
        (((adjMaskLit.getD a 0 / pow2Lit.getD b 1) % 2 == 1) == fastShareEdge a b)) = true ∧
    dualEdges60Lit.length = 60 ∧
    dualEdges60Lit.Nodup ∧
    (dualEdges60Lit.all fun (a, b) => a < b && shareEdge a b) = true ∧
    ((List.range 24).all fun f0 =>
      let st := star4Lit.getD f0 []
      st.length == 10 && nodupBool st &&
      st.all fun q =>
        q.length == 4 && nodupBool q && q.getD 0 0 == f0 &&
        fastShareEdge (q.getD 0 0) (q.getD 1 0) &&
        fastShareEdge (q.getD 1 0) (q.getD 2 0) &&
        fastShareEdge (q.getD 2 0) (q.getD 3 0) &&
        fastShareEdge (q.getD 3 0) (q.getD 0 0) &&
        (commonVertex q).length == 1) = true := by
  have hlen : (dualEdges60Lit.length == 60) = true := by decide +kernel
  have hnd : nodupBool dualEdges60Lit = true := by decide +kernel
  exact ⟨by decide +kernel, by decide +kernel, beq_iff_eq.mp hlen,
    nodupBool_sound hnd, by decide +kernel, by decide +kernel⟩

/-- The `6` disjoint `{s₀, s₂}`-squares of `S₄`, ordered `[p, p s₂, p s₀ s₂, p s₀]`. -/
def sixSquaresS4 : List (List ℕ) :=
  [[0, 1, 7, 6],
   [2, 3, 13, 12],
   [4, 5, 19, 18],
   [8, 9, 15, 14],
   [10, 11, 21, 20],
   [16, 17, 23, 22]]

/-- Disjointness of `q` (`4` pentagons) from an already-used pentagon list `used` (`0` bitwise ops). -/
def disjointFrom (used q : List ℕ) : Bool :=
  q.all fun x => !used.contains x

/-- Assemble a `24`-entry map `ψ : S₄ → Fin 24` from its values on the `6` disjoint squares. -/
def assembleSixSquares (q0 q1 q2 q3 q4 q5 : List ℕ) : List ℕ :=
  [q0.getD 0 0, q0.getD 1 0, q1.getD 0 0, q1.getD 1 0,
   q2.getD 0 0, q2.getD 1 0, q0.getD 3 0, q0.getD 2 0,
   q3.getD 0 0, q3.getD 1 0, q4.getD 0 0, q4.getD 1 0,
   q1.getD 3 0, q1.getD 2 0, q3.getD 3 0, q3.getD 2 0,
   q5.getD 0 0, q5.getD 1 0, q2.getD 3 0, q2.getD 2 0,
   q4.getD 3 0, q4.getD 2 0, q5.getD 3 0, q5.getD 2 0]

/-- Zero-list-allocation integer-packed DFS (`p2, am, nb, sp` passed as bound parameters so each table is
δ-unfolded **once**, with intermediate states represented as plain C-GMP `Nat` bitmasks!). -/
def searchMapsPacked (p2 am : List ℕ) (nb sp : List (List ℕ)) : List (List ℕ) :=
  let hasBit (m k : ℕ) : Bool := (m / p2.getD k 1) % 2 == 1
  let isAdj (a b : ℕ) : Bool := hasBit (am.getD a 0) b
  let free3 (m x y z : ℕ) : Bool := !hasBit m x && !hasBit m y && !hasBit m z
  let add4 (m w x y z : ℕ) : ℕ :=
    m + p2.getD w 0 + p2.getD x 0 + p2.getD y 0 + p2.getD z 0
  (sp.getD 0 []).flatMap fun c0 =>
    let f1 := c0 % 32
    let f7 := (c0 / 32) % 32
    let f6 := c0 / 1024
    let u0 := add4 0 0 f1 f7 f6
    ((nb.getD 0 []).filter fun a1 => !hasBit u0 a1).flatMap fun a1 =>
      ((sp.getD a1 []).filter fun c1 =>
        free3 u0 (c1 % 32) ((c1 / 32) % 32) (c1 / 1024)).flatMap fun c1 =>
        let f3 := c1 % 32
        let f13 := (c1 / 32) % 32
        let f12 := c1 / 1024
        let u1 := add4 u0 a1 f3 f13 f12
        ((nb.getD f1 []).filter fun a2 => !hasBit u1 a2).flatMap fun a2 =>
          ((sp.getD a2 []).filter fun c2 =>
            isAdj (c2 % 32) f3 &&
            free3 u1 (c2 % 32) ((c2 / 32) % 32) (c2 / 1024)).flatMap fun c2 =>
            let f5 := c2 % 32
            let f19 := (c2 / 32) % 32
            let f18 := c2 / 1024
            let u2 := add4 u1 a2 f5 f19 f18
            ((nb.getD f6 []).filter fun a3 => !hasBit u2 a3).flatMap fun a3 =>
              ((sp.getD a3 []).filter fun c3 =>
                isAdj (c3 / 1024) f12 &&
                free3 u2 (c3 % 32) ((c3 / 32) % 32) (c3 / 1024)).flatMap fun c3 =>
                let f9 := c3 % 32
                let f15 := (c3 / 32) % 32
                let f14 := c3 / 1024
                let u3 := add4 u2 a3 f9 f15 f14
                ((nb.getD f7 []).filter fun a4 => !hasBit u3 a4).flatMap fun a4 =>
                  ((sp.getD a4 []).filter fun c4 =>
                    isAdj (c4 % 32) f9 &&
                    isAdj (c4 / 1024) f18 &&
                    free3 u3 (c4 % 32) ((c4 / 32) % 32) (c4 / 1024)).flatMap fun c4 =>
                    let f11 := c4 % 32
                    let f21 := (c4 / 32) % 32
                    let f20 := c4 / 1024
                    let u4 := add4 u3 a4 f11 f21 f20
                    ((nb.getD f13 []).filter fun a5 => !hasBit u4 a5).flatMap fun a5 =>
                      ((sp.getD a5 []).filter fun c5 =>
                        isAdj (c5 % 32) f15 &&
                        isAdj ((c5 / 32) % 32) f21 &&
                        isAdj (c5 / 1024) f19 &&
                        free3 u4 (c5 % 32) ((c5 / 32) % 32) (c5 / 1024)).map fun c5 =>
                        [0, f1, a1, f3, a2, f5, f6, f7, a3, f9, a4, f11,
                         f12, f13, f14, f15, a5, c5 % 32, f18, f19, f20, f21,
                         c5 / 1024, (c5 / 32) % 32]

/-- Constructive exhaustive enumeration of ALL valid square-preserving permutohedron maps
`ψ : S₄ → Fin 24` normalized by `ψ([0, 1, 2, 3]) = 0`. -/
def allNormalizedPermutohedronMaps : List (List ℕ) :=
  searchMapsPacked pow2Lit adjMaskLit dualNbrsLit star4PackLit

/-- Full validity predicate on a map `φ : List ℕ` (`24` pentagon indices): bijection onto `0..23`,
preserves all `36` adjacent-transposition edges, and maps all `6` squares onto Bring vertex stars. -/
def isValidPermutohedronMap (φ : List ℕ) : Bool :=
  φ.length == 24 && nodupBool φ && φ.all (· < 24) &&
    (List.range 24).all (fun p =>
      (List.range 3).all fun i => fastShareEdge (φ.getD p 0) (φ.getD (swIdx p i) 0)) &&
    sixSquaresS4.all fun sq =>
      let q0 := φ.getD (sq.getD 0 0) 0
      let q1 := φ.getD (sq.getD 1 0) 0
      let q2 := φ.getD (sq.getD 2 0) 0
      let q3 := φ.getD (sq.getD 3 0) 0
      (star4PackLit.getD q0 []).contains (q1 + 32 * (q2 + 32 * q3))

/-- Canonical `60`-element `List Bool` indicator of the `36` dual edges of `dualEdges60Lit` used by
`φ : S₄ → Fin 24` (`O(60)` `idxOf` checks, `0` intermediate list allocations). -/
def placementVec (φ : List ℕ) : List Bool :=
  dualEdges60Lit.map fun (a, b) =>
    let pa := φ.idxOf a
    let pb := φ.idxOf b
    swIdx pa 0 == pb || swIdx pa 1 == pb || swIdx pa 2 == pb

lemma placementVec_length (φ : List ℕ) : (placementVec φ).length = 60 := by
  simp only [placementVec, List.length_map]
  decide +kernel

/-- The **45** distinct `36`-edge placements of the `S₄` permutohedron inside the Bring dual map. -/
def placements45 : List (List Bool) :=
  (allNormalizedPermutohedronMaps.map placementVec).eraseDups

/-- Literal list of the `45` exact `vecToKey` integer encodings of `placements45`, verified equal to
`((allNormalizedPermutohedronMaps.map placementVec).map vecToKey).eraseDups`. -/
def placements45KeysLit : List ℕ :=
  [877480436172466791, 814341049399528103, 814342080459057767, 877479405112937127,
   877478241410885227, 814338854637946539, 814339885697476203, 877477210351355563,
   621370231422161715, 996121069848220775, 852981834228948295, 851996673958073447,
   997106230119095623, 681019202920371917, 962344055464129653, 819204819844857173,
   818219659573982325, 963329215735004501, 555516359901181109, 483775950005905077,
   555798384365250229, 483493925541835957, 503377835970702582, 1132114001117030332,
   1059809542293616060, 1131831976652961212, 1060091566757685180, 1135447537373114265,
   141275877254970330, 131727889939639226, 140712961665477562, 132290805529131994,
   138461166146268092, 130039010009922524, 139024081735760860, 129476094420429756,
   502876170135427915, 480716648151375179, 484932175799343947, 498660642487459147,
   517549706134190446, 1043307300651949018, 1021147778667896282, 1025363306315865050,
   1039091773003980250]

/-- Concrete representative `S₄` permutohedron embedding for the `30`-placement orbit (`|Stab| = 8`). -/
def rep30Map : List ℕ :=
  [0, 1, 4, 13, 5, 18, 3, 2, 9, 12, 8, 23, 22, 6, 19, 7, 20, 15, 17, 10, 16, 11, 21, 14]

/-- Concrete representative `S₄` permutohedron embedding for the `10`-placement orbit (`|Stab| = 24`). -/
def rep10Map : List ℕ :=
  [0, 1, 4, 22, 7, 19, 3, 2, 10, 17, 8, 16, 13, 6, 18, 5, 20, 15, 12, 9, 23, 11, 21, 14]

/-- Flat `60`-bool indicator literal for `BringPermutohedron.faceTable` (verified `== placementVec faceTable`),
avoiding call-by-name re-evaluation inside `actEdgePerm`. -/
def symVecLit : List Bool :=
  [true, false, true, true, false, false, true, true, false, true, true, false, true, false, true,
   true, true, false, false, true, false, false, true, false, true, true, false, true, true, false,
   true, false, true, true, false, true, true, false, true, false, true, true, true, false, true,
   true, true, false, true, true, false, false, true, true, true, false, true, false, false, true]

/-- Flat `60`-bool indicator literal for `rep30Map` (verified `== placementVec rep30Map`). -/
def rep30VecLit : List Bool :=
  [true, true, true, false, false, true, true, false, false, true, false, true, false, true, false,
   false, false, true, false, true, false, true, true, false, true, true, true, true, true, true,
   false, true, false, true, true, true, false, false, true, true, true, true, true, true, false,
   true, true, false, true, false, true, true, false, true, false, false, false, false, true, true]

/-- Flat `60`-bool indicator literal for `rep10Map` (verified `== placementVec rep10Map`). -/
def rep10VecLit : List Bool :=
  [true, true, true, false, false, true, false, true, false, true, false, true, false, false, true,
   false, false, true, false, true, true, true, true, false, true, true, true, true, false, true,
   false, true, false, true, true, true, true, false, true, true, false, true, true, true, false,
   true, true, false, true, false, true, true, false, true, false, false, false, false, true, true]

/-- Fast `5`-entry distinguishing key `φ[1..5]` on `allNormalizedPermutohedronMaps` (`90` distinct integers). -/
def mapSig5 (φ : List ℕ) : ℕ :=
  φ.getD 1 0 + 24 * (φ.getD 2 0 + 24 * (φ.getD 3 0 + 24 * (φ.getD 4 0 + 24 * φ.getD 5 0)))

/-- The `36`-edge placement indicator of `BringPermutohedron.faceTable` (the symmetric `S₄ × C₂` copy). -/
def symmetricPlacement : List Bool :=
  placementVec faceTable

/-- Flat literal table of all `90` normalized square-preserving permutohedron maps `ψ : S₄ → Fin 24`
with `ψ(id) = 0`, verified equal to `allNormalizedPermutohedronMaps` in a single linear spine comparison
so call-by-name WHNF never re-runs the DFS. -/
def maps90Lit : List (List ℕ) :=
  [[0, 1, 4, 13, 5, 18, 3, 2, 9, 12, 8, 23, 22, 6, 19, 7, 20, 15, 17, 10, 16, 11, 21, 14],
   [0, 1, 4, 13, 7, 12, 3, 2, 10, 18, 8, 23, 22, 6, 17, 5, 20, 15, 19, 9, 16, 11, 21, 14],
   [0, 1, 4, 22, 5, 17, 3, 2, 9, 19, 8, 16, 13, 6, 12, 7, 20, 15, 18, 10, 23, 11, 21, 14],
   [0, 1, 4, 22, 7, 19, 3, 2, 10, 17, 8, 16, 13, 6, 18, 5, 20, 15, 12, 9, 23, 11, 21, 14],
   [0, 1, 11, 16, 5, 17, 3, 2, 9, 19, 6, 22, 23, 8, 12, 7, 20, 15, 18, 10, 13, 4, 21, 14],
   [0, 1, 11, 16, 7, 19, 3, 2, 10, 17, 6, 22, 23, 8, 18, 5, 20, 15, 12, 9, 13, 4, 21, 14],
   [0, 1, 11, 23, 5, 18, 3, 2, 9, 12, 6, 13, 16, 8, 19, 7, 20, 15, 17, 10, 22, 4, 21, 14],
   [0, 1, 11, 23, 7, 12, 3, 2, 10, 18, 6, 13, 16, 8, 17, 5, 20, 15, 19, 9, 22, 4, 21, 14],
   [0, 1, 12, 9, 16, 8, 3, 2, 22, 4, 18, 5, 7, 19, 6, 13, 14, 21, 11, 23, 10, 17, 15, 20],
   [0, 3, 4, 13, 9, 12, 1, 2, 5, 18, 8, 23, 22, 6, 17, 10, 20, 21, 19, 7, 16, 11, 15, 14],
   [0, 3, 4, 13, 10, 18, 1, 2, 7, 12, 8, 23, 22, 6, 19, 9, 20, 21, 17, 5, 16, 11, 15, 14],
   [0, 3, 4, 22, 9, 19, 1, 2, 5, 17, 8, 16, 13, 6, 18, 10, 20, 21, 12, 7, 23, 11, 15, 14],
   [0, 3, 4, 22, 10, 17, 1, 2, 7, 19, 8, 16, 13, 6, 12, 9, 20, 21, 18, 5, 23, 11, 15, 14],
   [0, 3, 11, 16, 9, 19, 1, 2, 5, 17, 6, 22, 23, 8, 18, 10, 20, 21, 12, 7, 13, 4, 15, 14],
   [0, 3, 11, 16, 10, 17, 1, 2, 7, 19, 6, 22, 23, 8, 12, 9, 20, 21, 18, 5, 13, 4, 15, 14],
   [0, 3, 11, 23, 9, 12, 1, 2, 5, 18, 6, 13, 16, 8, 17, 10, 20, 21, 19, 7, 22, 4, 15, 14],
   [0, 3, 11, 23, 10, 18, 1, 2, 7, 12, 6, 13, 16, 8, 19, 9, 20, 21, 17, 5, 22, 4, 15, 14],
   [0, 3, 12, 7, 22, 6, 1, 2, 16, 11, 18, 10, 9, 19, 8, 23, 14, 15, 4, 13, 5, 17, 21, 20],
   [0, 1, 3, 10, 2, 18, 4, 5, 14, 11, 15, 23, 22, 17, 19, 16, 20, 8, 6, 13, 7, 12, 21, 9],
   [0, 1, 3, 10, 16, 11, 4, 5, 13, 18, 15, 23, 22, 17, 6, 2, 20, 8, 19, 14, 7, 12, 21, 9],
   [0, 1, 3, 22, 2, 6, 4, 5, 14, 19, 15, 7, 10, 17, 11, 16, 20, 8, 18, 13, 23, 12, 21, 9],
   [0, 1, 3, 22, 16, 19, 4, 5, 13, 6, 15, 7, 10, 17, 18, 2, 20, 8, 11, 14, 23, 12, 21, 9],
   [0, 1, 11, 14, 7, 15, 4, 5, 22, 3, 18, 2, 16, 19, 17, 10, 9, 21, 12, 23, 13, 6, 8, 20],
   [0, 1, 12, 7, 2, 6, 4, 5, 14, 19, 17, 22, 23, 15, 11, 16, 20, 8, 18, 13, 10, 3, 21, 9],
   [0, 1, 12, 7, 16, 19, 4, 5, 13, 6, 17, 22, 23, 15, 18, 2, 20, 8, 11, 14, 10, 3, 21, 9],
   [0, 1, 12, 23, 2, 18, 4, 5, 14, 11, 17, 10, 7, 15, 19, 16, 20, 8, 6, 13, 22, 3, 21, 9],
   [0, 1, 12, 23, 16, 11, 4, 5, 13, 18, 17, 10, 7, 15, 6, 2, 20, 8, 19, 14, 22, 3, 21, 9],
   [0, 4, 3, 10, 13, 18, 1, 5, 16, 11, 15, 23, 22, 17, 19, 14, 20, 21, 6, 2, 7, 12, 8, 9],
   [0, 4, 3, 10, 14, 11, 1, 5, 2, 18, 15, 23, 22, 17, 6, 13, 20, 21, 19, 16, 7, 12, 8, 9],
   [0, 4, 3, 22, 13, 6, 1, 5, 16, 19, 15, 7, 10, 17, 11, 14, 20, 21, 18, 2, 23, 12, 8, 9],
   [0, 4, 3, 22, 14, 19, 1, 5, 2, 6, 15, 7, 10, 17, 18, 13, 20, 21, 11, 16, 23, 12, 8, 9],
   [0, 4, 11, 16, 22, 17, 1, 5, 7, 12, 18, 13, 14, 19, 15, 23, 9, 8, 3, 10, 2, 6, 21, 20],
   [0, 4, 12, 7, 13, 6, 1, 5, 16, 19, 17, 22, 23, 15, 11, 14, 20, 21, 18, 2, 10, 3, 8, 9],
   [0, 4, 12, 7, 14, 19, 1, 5, 2, 6, 17, 22, 23, 15, 18, 13, 20, 21, 11, 16, 10, 3, 8, 9],
   [0, 4, 12, 23, 13, 18, 1, 5, 16, 11, 17, 10, 7, 15, 19, 14, 20, 21, 6, 2, 22, 3, 8, 9],
   [0, 4, 12, 23, 14, 11, 1, 5, 2, 18, 17, 10, 7, 15, 6, 13, 20, 21, 19, 16, 22, 3, 8, 9],
   [0, 4, 1, 2, 5, 18, 12, 13, 9, 3, 21, 10, 7, 6, 19, 22, 20, 17, 15, 23, 14, 11, 8, 16],
   [0, 4, 1, 2, 22, 3, 12, 13, 23, 18, 21, 10, 7, 6, 15, 5, 20, 17, 19, 9, 14, 11, 8, 16],
   [0, 4, 1, 7, 5, 15, 12, 13, 9, 19, 21, 14, 2, 6, 3, 22, 20, 17, 18, 23, 10, 11, 8, 16],
   [0, 4, 1, 7, 22, 19, 12, 13, 23, 15, 21, 14, 2, 6, 18, 5, 20, 17, 3, 9, 10, 11, 8, 16],
   [0, 4, 3, 9, 14, 21, 12, 13, 7, 1, 18, 5, 22, 19, 6, 2, 16, 8, 11, 10, 23, 15, 17, 20],
   [0, 4, 11, 10, 5, 18, 12, 13, 9, 3, 6, 2, 14, 21, 19, 22, 20, 17, 15, 23, 7, 1, 8, 16],
   [0, 4, 11, 10, 22, 3, 12, 13, 23, 18, 6, 2, 14, 21, 15, 5, 20, 17, 19, 9, 7, 1, 8, 16],
   [0, 4, 11, 14, 5, 15, 12, 13, 9, 19, 6, 7, 10, 21, 3, 22, 20, 17, 18, 23, 2, 1, 8, 16],
   [0, 4, 11, 14, 22, 19, 12, 13, 23, 15, 6, 7, 10, 21, 18, 5, 20, 17, 3, 9, 2, 1, 8, 16],
   [0, 12, 1, 2, 9, 3, 4, 13, 5, 18, 21, 10, 7, 6, 15, 23, 20, 8, 19, 22, 14, 11, 17, 16],
   [0, 12, 1, 2, 23, 18, 4, 13, 22, 3, 21, 10, 7, 6, 19, 9, 20, 8, 15, 5, 14, 11, 17, 16],
   [0, 12, 1, 7, 9, 19, 4, 13, 5, 15, 21, 14, 2, 6, 18, 23, 20, 8, 3, 22, 10, 11, 17, 16],
   [0, 12, 1, 7, 23, 15, 4, 13, 22, 19, 21, 14, 2, 6, 3, 9, 20, 8, 18, 5, 10, 11, 17, 16],
   [0, 12, 3, 22, 7, 6, 4, 13, 14, 11, 18, 23, 9, 19, 21, 10, 16, 17, 1, 2, 5, 15, 8, 20],
   [0, 12, 11, 10, 9, 3, 4, 13, 5, 18, 6, 2, 14, 21, 15, 23, 20, 8, 19, 22, 7, 1, 17, 16],
   [0, 12, 11, 10, 23, 18, 4, 13, 22, 3, 6, 2, 14, 21, 19, 9, 20, 8, 15, 5, 7, 1, 17, 16],
   [0, 12, 11, 14, 9, 19, 4, 13, 5, 15, 6, 7, 10, 21, 18, 23, 20, 8, 3, 22, 2, 1, 17, 16],
   [0, 12, 11, 14, 23, 15, 4, 13, 22, 19, 6, 7, 10, 21, 3, 9, 20, 8, 18, 5, 2, 1, 17, 16],
   [0, 11, 1, 7, 14, 15, 12, 23, 9, 3, 18, 10, 16, 19, 8, 2, 22, 6, 4, 5, 13, 21, 17, 20],
   [0, 11, 3, 2, 10, 18, 12, 23, 7, 1, 15, 5, 9, 8, 19, 16, 20, 17, 21, 13, 14, 4, 6, 22],
   [0, 11, 3, 2, 16, 1, 12, 23, 13, 18, 15, 5, 9, 8, 21, 10, 20, 17, 19, 7, 14, 4, 6, 22],
   [0, 11, 3, 9, 10, 21, 12, 23, 7, 19, 15, 14, 2, 8, 1, 16, 20, 17, 18, 13, 5, 4, 6, 22],
   [0, 11, 3, 9, 16, 19, 12, 23, 13, 21, 15, 14, 2, 8, 18, 10, 20, 17, 1, 7, 5, 4, 6, 22],
   [0, 11, 4, 5, 10, 18, 12, 23, 7, 1, 8, 2, 14, 15, 19, 16, 20, 17, 21, 13, 9, 3, 6, 22],
   [0, 11, 4, 5, 16, 1, 12, 23, 13, 18, 8, 2, 14, 15, 21, 10, 20, 17, 19, 7, 9, 3, 6, 22],
   [0, 11, 4, 14, 10, 21, 12, 23, 7, 19, 8, 9, 5, 15, 1, 16, 20, 17, 18, 13, 2, 3, 6, 22],
   [0, 11, 4, 14, 16, 19, 12, 23, 13, 21, 8, 9, 5, 15, 18, 10, 20, 17, 1, 7, 2, 3, 6, 22],
   [0, 12, 1, 16, 9, 8, 11, 23, 14, 4, 18, 13, 7, 19, 15, 5, 22, 17, 3, 2, 10, 21, 6, 20],
   [0, 12, 3, 2, 7, 1, 11, 23, 10, 18, 15, 5, 9, 8, 21, 13, 20, 6, 19, 16, 14, 4, 17, 22],
   [0, 12, 3, 2, 13, 18, 11, 23, 16, 1, 15, 5, 9, 8, 19, 7, 20, 6, 21, 10, 14, 4, 17, 22],
   [0, 12, 3, 9, 7, 19, 11, 23, 10, 21, 15, 14, 2, 8, 18, 13, 20, 6, 1, 16, 5, 4, 17, 22],
   [0, 12, 3, 9, 13, 21, 11, 23, 16, 19, 15, 14, 2, 8, 1, 7, 20, 6, 18, 10, 5, 4, 17, 22],
   [0, 12, 4, 5, 7, 1, 11, 23, 10, 18, 8, 2, 14, 15, 21, 13, 20, 6, 19, 16, 9, 3, 17, 22],
   [0, 12, 4, 5, 13, 18, 11, 23, 16, 1, 8, 2, 14, 15, 19, 7, 20, 6, 21, 10, 9, 3, 17, 22],
   [0, 12, 4, 14, 7, 19, 11, 23, 10, 21, 8, 9, 5, 15, 18, 13, 20, 6, 1, 16, 2, 3, 17, 22],
   [0, 12, 4, 14, 13, 21, 11, 23, 16, 19, 8, 9, 5, 15, 1, 7, 20, 6, 18, 10, 2, 3, 17, 22],
   [0, 3, 1, 5, 2, 18, 11, 10, 14, 4, 21, 13, 16, 17, 19, 22, 20, 6, 8, 23, 9, 12, 15, 7],
   [0, 3, 1, 5, 22, 4, 11, 10, 23, 18, 21, 13, 16, 17, 8, 2, 20, 6, 19, 14, 9, 12, 15, 7],
   [0, 3, 1, 16, 2, 8, 11, 10, 14, 19, 21, 9, 5, 17, 4, 22, 20, 6, 18, 23, 13, 12, 15, 7],
   [0, 3, 1, 16, 22, 19, 11, 10, 23, 8, 21, 9, 5, 17, 18, 2, 20, 6, 4, 14, 13, 12, 15, 7],
   [0, 3, 4, 14, 9, 21, 11, 10, 16, 1, 18, 2, 22, 19, 17, 5, 7, 15, 12, 13, 23, 8, 6, 20],
   [0, 3, 12, 9, 2, 8, 11, 10, 14, 19, 17, 16, 13, 21, 4, 22, 20, 6, 18, 23, 5, 1, 15, 7],
   [0, 3, 12, 9, 22, 19, 11, 10, 23, 8, 17, 16, 13, 21, 18, 2, 20, 6, 4, 14, 5, 1, 15, 7],
   [0, 3, 12, 13, 2, 18, 11, 10, 14, 4, 17, 5, 9, 21, 19, 22, 20, 6, 8, 23, 16, 1, 15, 7],
   [0, 3, 12, 13, 22, 4, 11, 10, 23, 18, 17, 5, 9, 21, 8, 2, 20, 6, 19, 14, 16, 1, 15, 7],
   [0, 11, 1, 5, 14, 4, 3, 10, 2, 18, 21, 13, 16, 17, 8, 23, 20, 15, 19, 22, 9, 12, 6, 7],
   [0, 11, 1, 5, 23, 18, 3, 10, 22, 4, 21, 13, 16, 17, 19, 14, 20, 15, 8, 2, 9, 12, 6, 7],
   [0, 11, 1, 16, 14, 19, 3, 10, 2, 8, 21, 9, 5, 17, 18, 23, 20, 15, 4, 22, 13, 12, 6, 7],
   [0, 11, 1, 16, 23, 8, 3, 10, 22, 19, 21, 9, 5, 17, 4, 14, 20, 15, 18, 2, 13, 12, 6, 7],
   [0, 11, 4, 22, 16, 17, 3, 10, 9, 12, 18, 23, 14, 19, 21, 13, 7, 6, 1, 5, 2, 8, 15, 20],
   [0, 11, 12, 9, 14, 19, 3, 10, 2, 8, 17, 16, 13, 21, 18, 23, 20, 15, 4, 22, 5, 1, 6, 7],
   [0, 11, 12, 9, 23, 8, 3, 10, 22, 19, 17, 16, 13, 21, 4, 14, 20, 15, 18, 2, 5, 1, 6, 7],
   [0, 11, 12, 13, 14, 4, 3, 10, 2, 18, 17, 5, 9, 21, 8, 23, 20, 15, 19, 22, 16, 1, 6, 7],
   [0, 11, 12, 13, 23, 18, 3, 10, 22, 4, 17, 5, 9, 21, 19, 14, 20, 15, 8, 2, 16, 1, 6, 7]]

/-- Index `0..44` in `placements45KeysLit` of each of the `90` maps in `maps90Lit` (`2 : 1` projection). -/
def mapToKeyIdx90Lit : List ℕ :=
  [0, 1, 2, 3, 4, 5, 6, 7, 8, 2, 3, 0, 1, 6, 7, 4, 5, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 12, 11, 10,
   9, 13, 17, 16, 15, 14, 18, 19, 20, 21, 22, 23, 24, 25, 26, 20, 21, 18, 19, 22, 25, 26, 23, 24, 27, 28, 29, 30, 31, 32,
   33, 34, 35, 27, 30, 31, 28, 29, 34, 35, 32, 33, 36, 37, 38, 39, 40, 41, 42, 43, 44, 38, 39, 36, 37, 40, 43, 44, 41, 42]

/-- Verifier for the `90` normalized maps in `maps90Lit` and their `2 : 1` projection onto
`placements45KeysLit` (`90` `O(1)` checks, `0` DFS calls). -/
def verifyMaps90AndPlacements45 : Bool :=
  symVecLit == symmetricPlacement &&
  rep30VecLit == placementVec rep30Map &&
  rep10VecLit == placementVec rep10Map &&
  maps90Lit.length == 90 &&
  nodupBool (maps90Lit.map mapSig5) &&
  maps90Lit.all isValidPermutohedronMap &&
  (List.range 90).all (fun i =>
    let φ := maps90Lit.getD i []
    let v := placementVec φ
    let ki := mapToKeyIdx90Lit.getD i 0
    ki < 45 &&
    (v.filter (· == true)).length == 36 &&
    vecToKey v == placements45KeysLit.getD ki 0) &&
  (List.range 45).all (fun k => mapToKeyIdx90Lit.contains k) &&
  placements45KeysLit.length == 45 &&
  nodupBool placements45KeysLit &&
  placements45KeysLit.contains (vecToKey symVecLit) &&
  (List.range 24).all (fun p0 =>
    placementVec ((List.range 24).map fun q => faceTable.getD (mulS4Idx p0 q) 0) == symVecLit)

/-! ### Schreier–Sims `5 × 4 × 3 × 2 × 2 = 240` Generators of `Aut(BringMap) ≅ S₅ × C₂` -/

def v_c5 : List ℕ := [6, 10, 7, 8, 9, 11, 12, 16, 13, 14, 15, 17, 18, 22, 19, 20, 21, 23, 24, 28, 25, 26, 27, 29, 0, 1, 2, 3, 4, 5]
def f_c5 : List ℕ := [0, 4, 5, 1, 12, 13, 15, 14, 17, 16, 2, 3, 11, 23, 9, 21, 22, 6, 18, 19, 20, 8, 7, 10]
def e_c5 : List ℕ := [2, 0, 4, 1, 3, 16, 17, 18, 19, 6, 20, 21, 22, 8, 5, 7, 44, 45, 34, 27, 47, 24, 46, 48, 52, 51, 28, 41, 50, 49, 53, 56, 55, 38, 42, 54, 31, 9, 10, 12, 11, 13, 15, 14, 43, 37, 57, 33, 36, 35, 30, 59, 40, 26, 58, 25, 23, 39, 29, 32]

def v_c4 : List ℕ := [0, 4, 1, 2, 3, 5, 15, 14, 17, 16, 12, 13, 21, 20, 23, 22, 18, 19, 27, 26, 29, 28, 24, 25, 6, 7, 8, 9, 10, 11]
def f_c4 : List ℕ := [1, 2, 3, 0, 7, 6, 9, 8, 10, 11, 4, 5, 16, 19, 15, 20, 18, 13, 22, 23, 21, 14, 12, 17]
def e_c4 : List ℕ := [5, 0, 7, 6, 8, 9, 10, 11, 12, 1, 13, 14, 15, 3, 2, 4, 23, 29, 28, 27, 25, 24, 26, 30, 35, 36, 34, 31, 32, 33, 37, 39, 40, 38, 42, 43, 41, 16, 17, 19, 18, 20, 22, 21, 54, 53, 58, 49, 51, 52, 48, 59, 55, 46, 57, 47, 44, 56, 45, 50]

def v_c3 : List ℕ := [4, 0, 3, 5, 1, 2, 14, 15, 12, 13, 17, 16, 20, 21, 18, 19, 23, 22, 6, 7, 8, 9, 10, 11, 27, 26, 29, 28, 24, 25]
def f_c3 : List ℕ := [5, 18, 10, 17, 15, 23, 21, 13, 3, 22, 16, 1, 4, 14, 7, 12, 2, 8, 11, 6, 9, 19, 20, 0]
def e_c3 : List ℕ := [22, 21, 20, 6, 16, 39, 57, 46, 12, 38, 40, 14, 37, 56, 53, 55, 52, 48, 28, 51, 45, 33, 43, 47, 50, 36, 59, 17, 44, 24, 15, 9, 13, 1, 19, 26, 58, 8, 31, 42, 54, 7, 5, 0, 18, 2, 41, 49, 27, 23, 29, 34, 4, 11, 10, 30, 32, 3, 25, 35]

def v_c2 : List ℕ := [3, 5, 4, 0, 2, 1, 12, 13, 14, 15, 16, 17, 6, 7, 8, 9, 10, 11, 20, 21, 18, 19, 23, 22, 26, 27, 24, 25, 29, 28]
def f_c2 : List ℕ := [4, 13, 6, 22, 0, 12, 2, 18, 20, 17, 19, 14, 5, 1, 11, 23, 21, 9, 7, 10, 8, 16, 3, 15]
def e_c2 : List ℕ := [17, 19, 2, 18, 16, 24, 44, 46, 47, 26, 10, 25, 23, 56, 58, 15, 4, 0, 3, 1, 45, 34, 27, 12, 5, 11, 9, 22, 57, 39, 55, 59, 32, 51, 21, 38, 53, 49, 35, 29, 54, 41, 50, 48, 6, 20, 7, 8, 43, 37, 42, 33, 52, 36, 40, 30, 13, 28, 14, 31]

def v_fR : List ℕ := [5, 3, 4, 1, 2, 0, 11, 9, 10, 7, 8, 6, 17, 15, 16, 13, 14, 12, 23, 21, 22, 19, 20, 18, 29, 27, 28, 25, 26, 24]
def f_fR : List ℕ := [20, 21, 14, 15, 8, 9, 11, 10, 4, 5, 7, 6, 17, 16, 2, 3, 13, 12, 19, 18, 0, 1, 23, 22]
def e_fR : List ℕ := [59, 51, 32, 25, 55, 50, 36, 40, 47, 48, 41, 18, 49, 20, 28, 52, 30, 31, 11, 33, 13, 34, 35, 37, 42, 3, 43, 38, 14, 39, 16, 17, 2, 19, 21, 22, 6, 23, 27, 29, 7, 10, 24, 26, 53, 56, 54, 8, 9, 12, 5, 1, 15, 44, 46, 4, 45, 58, 57, 0]

/-- Verification predicate that `(vp, fp, ep)` is a genuine cellular automorphism of the Bring map
`{5, 4}` (`30` vertices, `24` pentagons, `60` dual edges, `0` `.Nodup` proof trees). -/
def isValidBringMapAutTriple (vp fp ep : List ℕ) : Bool :=
  vp.length == 30 && nodupBool vp && vp.all (· < 30) &&
  fp.length == 24 && nodupBool fp && fp.all (· < 24) &&
  ep.length == 60 && nodupBool ep && ep.all (· < 60) &&
  (List.range 30).all (fun u =>
    (List.range 4).all fun k =>
      QOU.Brings.MapColourings.adj (vp.getD u 0) (vp.getD (nbr u k) 0)) &&
  (List.range 24).all (fun f =>
    let pf := pentagons.getD f []
    let pimg := pentagons.getD (fp.getD f 0) []
    pf.all fun v => pimg.contains (vp.getD v 0)) &&
  (List.range 60).all fun k =>
    let (a, b) := dualEdges60Lit.getD k (0, 0)
    let fa := fp.getD a 0
    let fb := fp.getD b 0
    dualEdges60Lit.getD (ep.getD k 0) (0, 0) == (min fa fb, max fa fb)

/-- Spine-linear composition `cur.map (gen[·])` where `gen` is a literal generator list (`O(60)` WHNF,
zero call-by-name thunk duplication!). -/
def step60 (gen cur : List ℕ) : List ℕ :=
  cur.map fun k => gen.getD k 0

def iterStep60 (gen : List ℕ) : ℕ → List ℕ → List (List ℕ)
  | 0, _ => []
  | n + 1, cur => cur :: iterStep60 gen n (step60 gen cur)

/-- All `240` dual-edge permutations `(rev, ep)` of `Aut(BringMap) ≅ S₅ × C₂` via the spine-linear
`5 × 4 × 3 × 2 × 2 = 240` Schreier–Sims product (`0` nested `getD` thunks). -/
def all240EdgeAuts : List (Bool × List ℕ) :=
  (iterStep60 e_c5 5 (List.range 60)).flatMap fun s5 =>
    (iterStep60 e_c4 4 s5).flatMap fun s4 =>
      (iterStep60 e_c3 3 s4).flatMap fun s3 =>
        (iterStep60 e_c2 2 s3).flatMap fun s2 =>
          [(false, s2), (true, step60 e_fR s2)]

/-- Two-edge flag key `ep[0] + 60 * ep[1] < 3600` uniquely distinguishing all `240` Bring-map automorphisms. -/
def epFlagKey (ep : List ℕ) : ℕ :=
  ep.getD 0 0 + 60 * ep.getD 1 0

/-- Pullback action `ep.map (vec[·])` of a `60`-edge permutation `ep` on a flat `60`-bool literal `vec`. -/
def actEdgePerm (ep : List ℕ) (vec : List Bool) : List Bool :=
  ep.map fun idx => vec.getD idx false

/-- Helper checking `p45` is partitioned into pairwise-disjoint lists `o30`, `o10`, `o5` with `o30, o10, o5`
passed as strict function parameters (`0` call-by-name re-evaluation inside `p45.all`). -/
def checkOrbitPartition45 (p45 o30 o10 o5 : List ℕ) : Bool :=
  o30.length == 30 &&
  o10.length == 10 &&
  o5.length == 5 &&
  o30.all p45.contains &&
  o10.all p45.contains &&
  o5.all p45.contains &&
  p45.all (fun k => o30.contains k || o10.contains k || o5.contains k) &&
  o30.all (fun k => !o10.contains k && !o5.contains k) &&
  o10.all (fun k => !o5.contains k)

/-- Fast integer-keyed orbit & stabilizer verifier (`0` DFS calls, `0` `.Nodup` proof trees, `O(240 × 60)` WHNF). -/
def verifyOrbits30_10_5_and_Stab48 : Bool :=
  let auts := all240EdgeAuts
  let orbKeysOf (v : List Bool) : List ℕ :=
    (auts.map fun (_, ep) => vecToKey (actEdgePerm ep v)).eraseDups
  let orb30 := orbKeysOf rep30VecLit
  let orb10 := orbKeysOf rep10VecLit
  let orb5 := orbKeysOf symVecLit
  let stab := auts.filter fun (_, ep) => actEdgePerm ep symVecLit == symVecLit
  isValidPermutohedronMap rep30Map &&
  isValidPermutohedronMap rep10Map &&
  isValidPermutohedronMap faceTable &&
  auts.length == 240 &&
  nodupBool (auts.map (epFlagKey ∘ Prod.snd)) &&
  checkOrbitPartition45 placements45KeysLit orb30 orb10 orb5 &&
  orb5.contains (vecToKey symVecLit) &&
  stab.length == 48 &&
  (stab.filter fun pr => !pr.1).length == 24 &&
  (stab.filter fun pr => pr.1).length == 24

/-- The `8` hexagonal `6`-cycles of `S₄`:
- `4` `{s₀, s₁}`-cosets indexed by `p[3] ∈ {3, 2, 1, 0}` (`h01Bases = [0, 1, 3, 9]`),
- `4` `{s₁, s₂}`-cosets indexed by `p[0] ∈ {0, 1, 2, 3}` (`h12Bases = [0, 6, 12, 18]`),
mapped to pentagon `6`-cycles via `BringPermutohedron.faceTable`. -/
def eightHexagonsS4 : List (List ℕ) :=
  let h01Bases := [0, 1, 3, 9]
  let h12Bases := [0, 6, 12, 18]
  let cyc (b i j : ℕ) : List ℕ :=
    let p0 := b
    let p1 := swIdx p0 i
    let p2 := swIdx p1 j
    let p3 := swIdx p2 i
    let p4 := swIdx p3 j
    let p5 := swIdx p4 i
    [p0, p1, p2, p3, p4, p5].map fun p => faceTable.getD p 0
  (h01Bases.map fun b => cyc b 0 1) ++ (h12Bases.map fun b => cyc b 1 2)

/-- The `60 - 36 = 24` dual edges of `Γ*` NOT used by `symmetricPlacement`. -/
def leftover24DualEdges : List (ℕ × ℕ) :=
  ((List.range 60).filter fun k => !(symmetricPlacement.getD k false)).map fun k =>
    dualEdges60Lit.getD k (0, 0)

set_option maxHeartbeats 400000 in
lemma allNormalizedPermutohedronMaps_eq_maps90Lit :
    allNormalizedPermutohedronMaps = maps90Lit :=
  (@beq_iff_eq (List (List ℕ)) _ _ allNormalizedPermutohedronMaps maps90Lit).mp
    (by decide +kernel)

lemma verifyMaps90AndPlacements45_true :
    verifyMaps90AndPlacements45 = true := by
  decide +kernel

def checkPlacements45KeysNodup : Bool :=
  nodupBool placements45KeysLit

lemma checkPlacements45KeysNodup_true :
    checkPlacements45KeysNodup = true := by
  decide +kernel

/-- **Exhaustive `45` Placements of the `S₄` Permutohedron in the Bring Map (`qou-pm4z` (a)).**
`allNormalizedPermutohedronMaps = maps90Lit` and `verifyMaps90AndPlacements45 = true` kernel-certify
that `allNormalizedPermutohedronMaps` has length `90` with `90` distinct `mapSig5` signatures, every map
satisfies `isValidPermutohedronMap` with `36` dual edges, and projects `2 : 1` onto the `45` distinct
keys `placements45KeysLit` (containing `vecToKey symVecLit`, invariant under all `24` left-`S₄` translations). -/
theorem permutohedron_placements_exhaustive_45 :
    allNormalizedPermutohedronMaps = maps90Lit ∧
    verifyMaps90AndPlacements45 = true ∧
    placements45KeysLit.length = 45 ∧
    placements45KeysLit.Nodup :=
  ⟨allNormalizedPermutohedronMaps_eq_maps90Lit,
   verifyMaps90AndPlacements45_true,
   rfl,
   @nodupBool_sound ℕ _ _ placements45KeysLit checkPlacements45KeysNodup_true⟩

def checkAuts240Len : Bool :=
  all240EdgeAuts.length == 240

def checkAuts240FlagsNodup : Bool :=
  nodupBool ((all240EdgeAuts.map Prod.snd).map epFlagKey)

lemma checkAuts240Len_true : checkAuts240Len = true := by decide +kernel
lemma checkAuts240FlagsNodup_true : checkAuts240FlagsNodup = true := by decide +kernel
lemma verifyOrbits30_10_5_and_Stab48_true : verifyOrbits30_10_5_and_Stab48 = true := by
  decide +kernel

/-- **Full `240`-Element Bring-Map Automorphism Group `S₅ × C₂`, `30 + 10 + 5 = 45` Orbits, &
Order-`48` (`S₄ × C₂`) Stabilizer (`qou-pm4z` (a)–(b)).** -/
theorem permutohedron_orbits_30_10_5_and_stabilizer_48 :
    isValidBringMapAutTriple v_c5 f_c5 e_c5 = true ∧
    isValidBringMapAutTriple v_c4 f_c4 e_c4 = true ∧
    isValidBringMapAutTriple v_c3 f_c3 e_c3 = true ∧
    isValidBringMapAutTriple v_c2 f_c2 e_c2 = true ∧
    isValidBringMapAutTriple v_fR f_fR e_fR = true ∧
    verifyOrbits30_10_5_and_Stab48 = true ∧
    all240EdgeAuts.length = 240 ∧
    (all240EdgeAuts.map Prod.snd).Nodup ∧
    30 + 10 + 5 = 45 ∧
    5 * 48 = 240 := by
  have hlen240 : all240EdgeAuts.length = 240 :=
    (@beq_iff_eq ℕ _ _ all240EdgeAuts.length 240).mp checkAuts240Len_true
  have hnd240 : (all240EdgeAuts.map Prod.snd).Nodup :=
    List.Nodup.of_map epFlagKey
      (@nodupBool_sound ℕ _ _ ((all240EdgeAuts.map Prod.snd).map epFlagKey)
        checkAuts240FlagsNodup_true)
  exact ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
    by decide +kernel, verifyOrbits30_10_5_and_Stab48_true, hlen240, hnd240, rfl, rfl⟩

/-- **The `8` Hexagonal `6`-Cycles Surround Zero Bring Vertices & Leftover `24` Dual Edges
(`qou-pm4z` (c)).** -/
theorem permutohedron_eight_hexagons_around_no_vertex_and_leftover_24 :
    eightHexagonsS4.length = 8 ∧
    (eightHexagonsS4.map fun H => (List.range 24).filter fun f => H.contains f).Nodup ∧
    eightHexagonsS4.all (fun H =>
      H.length == 6 && nodupBool H &&
      (List.range 6).all fun k => shareEdge (H.getD k 0) (H.getD ((k + 1) % 6) 0)) = true ∧
    eightHexagonsS4.all (fun H =>
      (List.range 30).all fun v =>
        (H.filter fun f => (pentagons.getD f []).contains v).length ≤ 2) = true ∧
    eightHexagonsS4.all (fun H => (commonVertex H).isEmpty) = true ∧
    leftover24DualEdges.length = 24 ∧
    ((List.range 24).all fun f =>
      (leftover24DualEdges.filter fun (a, b) => a == f || b == f).length == 2) = true := by
  have hlen8 : (eightHexagonsS4.length == 8) = true := by decide +kernel
  have hnd8 : nodupBool (eightHexagonsS4.map fun H => (List.range 24).filter fun f => H.contains f) =
      true := by decide +kernel
  have hlen24 : (leftover24DualEdges.length == 24) = true := by decide +kernel
  exact ⟨beq_iff_eq.mp hlen8, nodupBool_sound hnd8, by decide +kernel,
    by decide +kernel, by decide +kernel, beq_iff_eq.mp hlen24, by decide +kernel⟩

end PermutohedronPlacementsAndSymmetry

/-! ## Part II — `qou-lt24`: Explicit Ribbon-Triangulation Isomorphism `BringLiftedTriangulation ≃ deg3_icosahedral_surface` -/

section LiftedTriangulationDartIsomorphism

/-- The `60` even permutations of `{0, 1, 2, 3, 4}` (`A₅`) in lexicographic order. -/
def a5Perms : List (List ℕ) :=
  [[0, 1, 2, 3, 4], [0, 1, 3, 4, 2], [0, 1, 4, 2, 3], [0, 2, 1, 4, 3], [0, 2, 3, 1, 4],
   [0, 2, 4, 3, 1], [0, 3, 1, 2, 4], [0, 3, 2, 4, 1], [0, 3, 4, 1, 2], [0, 4, 1, 3, 2],
   [0, 4, 2, 1, 3], [0, 4, 3, 2, 1], [1, 0, 2, 4, 3], [1, 0, 3, 2, 4], [1, 0, 4, 3, 2],
   [1, 2, 0, 3, 4], [1, 2, 3, 4, 0], [1, 2, 4, 0, 3], [1, 3, 0, 4, 2], [1, 3, 2, 0, 4],
   [1, 3, 4, 2, 0], [1, 4, 0, 2, 3], [1, 4, 2, 3, 0], [1, 4, 3, 0, 2], [2, 0, 1, 3, 4],
   [2, 0, 3, 4, 1], [2, 0, 4, 1, 3], [2, 1, 0, 4, 3], [2, 1, 3, 0, 4], [2, 1, 4, 3, 0],
   [2, 3, 0, 1, 4], [2, 3, 1, 4, 0], [2, 3, 4, 0, 1], [2, 4, 0, 3, 1], [2, 4, 1, 0, 3],
   [2, 4, 3, 1, 0], [3, 0, 1, 4, 2], [3, 0, 2, 1, 4], [3, 0, 4, 2, 1], [3, 1, 0, 2, 4],
   [3, 1, 2, 4, 0], [3, 1, 4, 0, 2], [3, 2, 0, 4, 1], [3, 2, 1, 0, 4], [3, 2, 4, 1, 0],
   [3, 4, 0, 1, 2], [3, 4, 1, 2, 0], [3, 4, 2, 0, 1], [4, 0, 1, 2, 3], [4, 0, 2, 3, 1],
   [4, 0, 3, 1, 2], [4, 1, 0, 3, 2], [4, 1, 2, 0, 3], [4, 1, 3, 2, 0], [4, 2, 0, 1, 3],
   [4, 2, 1, 3, 0], [4, 2, 3, 0, 1], [4, 3, 0, 2, 1], [4, 3, 1, 0, 2], [4, 3, 2, 1, 0]]

/-- Image list `[g 0, g 1, g 2, g 3, g 4]` of an element `g : IcoGroup` (`alternatingGroup (Fin 5)`). -/
def icoGroupToList (g : IcoGroup) : List ℕ :=
  [(g.1 0).val, (g.1 1).val, (g.1 2).val, (g.1 3).val, (g.1 4).val]

/-- Analytical homomorphic multiplication law `icoGroupToList (g * h) = mulImg (icoGroupToList g) (icoGroupToList h)`
(`0` enumeration over `Perm (Fin 5)`). -/
lemma icoGroupToList_mul (g h : IcoGroup) :
    icoGroupToList (g * h) = mulImg (icoGroupToList g) (icoGroupToList h) := by
  have hget : ∀ (x : IcoGroup) (i : Fin 5), (icoGroupToList x).getD i.val 0 = (x.1 i).val := by
    intro x i
    fin_cases i <;> rfl
  unfold mulImg
  have hr : List.range 5 = [0, 1, 2, 3, 4] := rfl
  rw [hr]
  simp only [List.map_cons, List.map_nil]
  have h0 := hget h 0; have h1 := hget h 1; have h2 := hget h 2
  have h3 := hget h 3; have h4 := hget h 4
  dsimp only [Fin.val_zero] at h0
  change (icoGroupToList h).getD 1 0 = (h.1 1).val at h1
  change (icoGroupToList h).getD 2 0 = (h.1 2).val at h2
  change (icoGroupToList h).getD 3 0 = (h.1 3).val at h3
  change (icoGroupToList h).getD 4 0 = (h.1 4).val at h4
  rw [h0, h1, h2, h3, h4,
    hget g (h.1 0), hget g (h.1 1), hget g (h.1 2), hget g (h.1 3), hget g (h.1 4)]
  rfl

lemma icoGroupToList_one : icoGroupToList 1 = [0, 1, 2, 3, 4] := rfl

lemma icoGroupToList_ico_s5 : icoGroupToList ico_s5 = [1, 2, 3, 4, 0] := by decide

lemma icoGroupToList_ico_a2 : icoGroupToList ico_a2 = [1, 0, 3, 2, 4] := by decide

/-- Analytical injectivity of `icoGroupToList` on `IcoGroup` (`0` `120 × 120` enumeration). -/
lemma icoGroupToList_injective : Function.Injective icoGroupToList := by
  intro g1 g2 h
  apply Subtype.ext
  apply Equiv.Perm.ext
  intro x
  fin_cases x
  · exact Fin.ext (by simpa [icoGroupToList] using congrArg (fun l => l.getD 0 0) h)
  · exact Fin.ext (by simpa [icoGroupToList] using congrArg (fun l => l.getD 1 0) h)
  · exact Fin.ext (by simpa [icoGroupToList] using congrArg (fun l => l.getD 2 0) h)
  · exact Fin.ext (by simpa [icoGroupToList] using congrArg (fun l => l.getD 3 0) h)
  · exact Fin.ext (by simpa [icoGroupToList] using congrArg (fun l => l.getD 4 0) h)

/-- Membership predicate in `a5Perms`, kept behind a definition so `a5Perms` is never unfolded
during unification in `Subgroup.closure_induction`. -/
def inA5Table (l : List ℕ) : Bool :=
  a5Perms.contains l

lemma list_all2_contains {α : Type*} [BEq α] [LawfulBEq α] (L : List α) (op : α → α → α)
    (h : (L.all fun p => L.all fun q => L.contains (op p q)) = true)
    {p q : α} (hp : L.contains p = true) (hq : L.contains q = true) :
    L.contains (op p q) = true := by
  have h1 := (List.all_eq_true.mp h) p (List.contains_iff_mem.mp hp)
  exact (List.all_eq_true.mp h1) q (List.contains_iff_mem.mp hq)

lemma list_getD_idxOf_of_contains {α : Type*} [BEq α] [LawfulBEq α] :
    ∀ (L : List α) (d x : α), L.contains x = true → L.getD (L.idxOf x) d = x
  | [], _, _, h => by simp at h
  | a :: as, d, x, h => by
    simp only [List.contains_cons, Bool.or_eq_true, beq_iff_eq] at h
    by_cases hax : a = x
    · subst hax
      simp [List.idxOf_cons_self]
    · have hbeq : (a == x) = false := beq_false_of_ne hax
      rcases h with rfl | hmem
      · exact absurd rfl hax
      · simp only [List.idxOf_cons, hbeq, cond_false, List.getD_cons_succ]
        exact list_getD_idxOf_of_contains as d x hmem

/-- Precomputed `60`-element right-multiplication tables on `a5Perms` for `ico_s5` and `ico_a2`
and left-multiplication tables for `ico_s5`, `ico_s5⁻¹`, and `ico_a2` (`O(60)` checks, `0` `60 × 60` scan!). -/
def a5MulS5Lit : List ℕ :=
  [16, 20, 22, 29, 31, 35, 40, 44, 46, 53, 55, 59, 5, 7, 11, 25, 32, 33, 38, 42,
   47, 49, 56, 57, 1, 8, 9, 14, 18, 23, 36, 41, 45, 50, 51, 58, 2, 3, 10, 12,
   17, 21, 26, 27, 34, 48, 52, 54, 0, 4, 6, 13, 15, 19, 24, 28, 30, 37, 39, 43]

def a5MulA2Lit : List ℕ :=
  [13, 14, 12, 26, 24, 25, 37, 38, 36, 50, 48, 49, 2, 0, 1, 28, 29, 27, 41, 39,
   40, 52, 53, 51, 4, 5, 3, 17, 15, 16, 43, 44, 42, 56, 54, 55, 8, 6, 7, 19,
   20, 18, 32, 30, 31, 58, 59, 57, 10, 11, 9, 23, 21, 22, 34, 35, 33, 47, 45, 46]

def a5LeftS5Lit : List ℕ :=
  [16, 17, 15, 19, 20, 18, 22, 23, 21, 12, 13, 14, 28, 29, 27, 31, 32, 30, 34, 35,
   33, 24, 25, 26, 40, 41, 39, 43, 44, 42, 46, 47, 45, 36, 37, 38, 52, 53, 51, 55,
   56, 54, 58, 59, 57, 48, 49, 50, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]

def a5LeftS5InvLit : List ℕ :=
  [48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 9, 10, 11, 2, 0, 1, 5, 3,
   4, 8, 6, 7, 21, 22, 23, 14, 12, 13, 17, 15, 16, 20, 18, 19, 33, 34, 35, 26,
   24, 25, 29, 27, 28, 32, 30, 31, 45, 46, 47, 38, 36, 37, 41, 39, 40, 44, 42, 43]

def a5LeftA2Lit : List ℕ :=
  [13, 12, 14, 18, 19, 20, 15, 16, 17, 21, 23, 22, 1, 0, 2, 6, 7, 8, 3, 4,
   5, 9, 11, 10, 39, 40, 41, 36, 37, 38, 43, 42, 44, 46, 45, 47, 27, 28, 29, 24,
   25, 26, 31, 30, 32, 34, 33, 35, 51, 53, 52, 48, 50, 49, 58, 57, 59, 55, 54, 56]

lemma icoGroupToList_ico_s5_inv : icoGroupToList ico_s5⁻¹ = [4, 0, 1, 2, 3] := by decide
lemma icoGroupToList_ico_a2_inv : icoGroupToList ico_a2⁻¹ = [1, 0, 3, 2, 4] := by decide

lemma mulImg_assoc_5 (a b c : List ℕ)
    (hc : ∀ k < 5, c.getD k 0 < 5) :
    mulImg (mulImg a b) c = mulImg a (mulImg b c) := by
  have hget_map : ∀ j < 5, (mulImg a b).getD j 0 = a.getD (b.getD j 0) 0 := by
    intro j hj
    interval_cases j <;> rfl
  show [(mulImg a b).getD (c.getD 0 0) 0, (mulImg a b).getD (c.getD 1 0) 0,
      (mulImg a b).getD (c.getD 2 0) 0, (mulImg a b).getD (c.getD 3 0) 0,
      (mulImg a b).getD (c.getD 4 0) 0] =
    [a.getD (b.getD (c.getD 0 0) 0) 0, a.getD (b.getD (c.getD 1 0) 0) 0,
      a.getD (b.getD (c.getD 2 0) 0) 0, a.getD (b.getD (c.getD 3 0) 0) 0,
      a.getD (b.getD (c.getD 4 0) 0) 0]
  rw [hget_map _ (hc 0 (by omega)), hget_map _ (hc 1 (by omega)),
    hget_map _ (hc 2 (by omega)), hget_map _ (hc 3 (by omega)),
    hget_map _ (hc 4 (by omega))]

def checkPermGenTable (tbl : List ℕ) (op : List ℕ → List ℕ) : Bool :=
  (List.range 60).all fun m =>
    let r := tbl.getD m 0
    r < 60 && a5Perms.getD r [] == op (a5Perms.getD m [])

lemma checkPermGenTable_get {tbl : List ℕ} {op : List ℕ → List ℕ}
    (h : checkPermGenTable tbl op = true) {m : ℕ} (hm : m < 60) :
    tbl.getD m 0 < 60 ∧ a5Perms.getD (tbl.getD m 0) [] = op (a5Perms.getD m []) := by
  have hm' := (List.all_eq_true.mp h) m (List.mem_range.mpr hm)
  simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hm'
  exact hm'

lemma a5Perms_len60 : a5Perms.length = 60 :=
  beq_iff_eq.mp (show (a5Perms.length == 60) = true by decide +kernel)

lemma a5Perms_nodupBool : nodupBool a5Perms = true := by decide +kernel

lemma a5Perms_entries_lt5 :
    ((List.range 60).all fun m => (List.range 5).all fun k => (a5Perms.getD m []).getD k 0 < 5) =
      true := by decide +kernel

lemma a5Perms_mul_id :
    ((List.range 60).all fun m =>
      mulImg [0, 1, 2, 3, 4] (a5Perms.getD m []) == a5Perms.getD m []) = true := by decide +kernel

lemma a5MulS5_checked :
    checkPermGenTable a5MulS5Lit (fun p => mulImg p [1, 2, 3, 4, 0]) = true := by decide +kernel

lemma a5MulA2_checked :
    checkPermGenTable a5MulA2Lit (fun p => mulImg p [1, 0, 3, 2, 4]) = true := by decide +kernel

lemma a5LeftS5_checked :
    checkPermGenTable a5LeftS5Lit (fun p => mulImg [1, 2, 3, 4, 0] p) = true := by decide +kernel

lemma a5LeftS5Inv_checked :
    checkPermGenTable a5LeftS5InvLit (fun p => mulImg [4, 0, 1, 2, 3] p) = true := by decide +kernel

lemma a5LeftA2_checked :
    checkPermGenTable a5LeftA2Lit (fun p => mulImg [1, 0, 3, 2, 4] p) = true := by decide +kernel

def PreservesA5Idx (g : IcoGroup) : Prop :=
  ∀ m < 60, ∃ r < 60, mulImg (icoGroupToList g) (a5Perms.getD m []) = a5Perms.getD r []

lemma preservesA5Idx_comp {x y : IcoGroup} (hx : PreservesA5Idx x) (hy : PreservesA5Idx y) :
    PreservesA5Idx (x * y) := by
  intro m hm
  obtain ⟨r1, hr1, heq1⟩ := hy m hm
  obtain ⟨r2, hr2, heq2⟩ := hx r1 hr1
  have hm_lt := (List.all_eq_true.mp a5Perms_entries_lt5) m (List.mem_range.mpr hm)
  have hlt5 : ∀ k < 5, (a5Perms.getD m []).getD k 0 < 5 := fun k hk =>
    of_decide_eq_true ((List.all_eq_true.mp hm_lt) k (List.mem_range.mpr hk))
  refine ⟨r2, hr2, ?_⟩
  rw [icoGroupToList_mul, mulImg_assoc_5 _ _ _ hlt5, heq1, heq2]

/-- Every `g : IcoGroup` maps via `icoGroupToList` into `a5Perms`, proved in `O(60)` generator steps
with `0` `60 × 60` table scan! -/
lemma icoGroupToList_mem_a5Perms (g : IcoGroup) : inA5Table (icoGroupToList g) = true := by
  have hsym : ∀ z : IcoGroup, PreservesA5Idx z ∧ PreservesA5Idx z⁻¹ := by
    intro z
    have hz : z ∈ Subgroup.closure ({ico_s5, ico_a2} : Set IcoGroup) := by
      rw [closure_ico_s5_a2]; trivial
    induction hz using Subgroup.closure_induction with
    | mem x hx =>
      rcases hx with rfl | rfl
      · refine ⟨fun m hm => ?_, fun m hm => ?_⟩
        · obtain ⟨hr, heq⟩ := checkPermGenTable_get a5LeftS5_checked hm
          rw [icoGroupToList_ico_s5]
          exact ⟨a5LeftS5Lit.getD m 0, hr, heq.symm⟩
        · obtain ⟨hr, heq⟩ := checkPermGenTable_get a5LeftS5Inv_checked hm
          rw [icoGroupToList_ico_s5_inv]
          exact ⟨a5LeftS5InvLit.getD m 0, hr, heq.symm⟩
      · refine ⟨fun m hm => ?_, fun m hm => ?_⟩
        · obtain ⟨hr, heq⟩ := checkPermGenTable_get a5LeftA2_checked hm
          rw [icoGroupToList_ico_a2]
          exact ⟨a5LeftA2Lit.getD m 0, hr, heq.symm⟩
        · obtain ⟨hr, heq⟩ := checkPermGenTable_get a5LeftA2_checked hm
          rw [icoGroupToList_ico_a2_inv]
          exact ⟨a5LeftA2Lit.getD m 0, hr, heq.symm⟩
    | one =>
      have hone : PreservesA5Idx 1 := by
        intro m hm
        have hm' := (List.all_eq_true.mp a5Perms_mul_id) m (List.mem_range.mpr hm)
        rw [beq_iff_eq] at hm'
        rw [icoGroupToList_one]
        exact ⟨m, hm, hm'⟩
      exact ⟨hone, by simpa only [inv_one] using hone⟩
    | mul x y _ _ ihx ihy =>
      refine ⟨preservesA5Idx_comp ihx.1 ihy.1, ?_⟩
      rw [mul_inv_rev]
      exact preservesA5Idx_comp ihy.2 ihx.2
    | inv y _ ihy =>
      exact ⟨ihy.2, by simpa only [inv_inv] using ihy.1⟩
  obtain ⟨r, hr, heqr⟩ := (hsym g).1 0 (by omega)
  have h0 : a5Perms.getD 0 [] = [0, 1, 2, 3, 4] := rfl
  have hmul_id : mulImg (icoGroupToList g) [0, 1, 2, 3, 4] = icoGroupToList g := rfl
  rw [h0, hmul_id] at heqr
  unfold inA5Table
  rw [List.contains_iff_mem, heqr]
  exact list_getD_mem_of_lt a5Perms [] (by rw [a5Perms_len60]; exact hr)

lemma icoGroupIdx_lt_60_and_getD (g : IcoGroup) :
    a5Perms.idxOf (icoGroupToList g) < 60 ∧
      a5Perms.getD (a5Perms.idxOf (icoGroupToList g)) [] = icoGroupToList g := by
  have hc : a5Perms.contains (icoGroupToList g) = true := icoGroupToList_mem_a5Perms g
  have hlt : a5Perms.idxOf (icoGroupToList g) < a5Perms.length :=
    List.idxOf_lt_length_iff.mpr (List.contains_iff_mem.mp hc)
  exact ⟨by rw [a5Perms_len60] at hlt; exact hlt,
    list_getD_idxOf_of_contains a5Perms [] (icoGroupToList g) hc⟩

/-- Canonical linear index `0..179` of a dart `(g, s) : Deg3Dart` (`IcoGroup × Fin 3`). -/
def deg3DartLinearIdx (d : Deg3Dart) : Fin 180 :=
  ⟨3 * a5Perms.idxOf (icoGroupToList d.1) + d.2.val, by
    have hg := (icoGroupIdx_lt_60_and_getD d.1).1
    have hs := d.2.isLt
    omega⟩

lemma deg3DartLinearIdx_injective : Function.Injective deg3DartLinearIdx := by
  rintro ⟨g1, s1⟩ ⟨g2, s2⟩ h
  have hval : 3 * a5Perms.idxOf (icoGroupToList g1) + s1.val =
      3 * a5Perms.idxOf (icoGroupToList g2) + s2.val := congrArg Fin.val h
  have hs1 := s1.isLt; have hs2 := s2.isLt
  have hidx : a5Perms.idxOf (icoGroupToList g1) = a5Perms.idxOf (icoGroupToList g2) := by omega
  have hs_eq : s1 = s2 := Fin.ext (by omega)
  have hlist : icoGroupToList g1 = icoGroupToList g2 := by
    rw [← (icoGroupIdx_lt_60_and_getD g1).2, ← (icoGroupIdx_lt_60_and_getD g2).2, hidx]
  exact Prod.ext (icoGroupToList_injective hlist) hs_eq

lemma deg3DartLinearIdx_bijective : Function.Bijective deg3DartLinearIdx := by
  refine (Fintype.bijective_iff_injective_and_card deg3DartLinearIdx).mpr
    ⟨deg3DartLinearIdx_injective, ?_⟩
  rw [card_deg3_dart, Fintype.card_fin]

/-- Explicit `180`-entry bijection mapping linear `Deg3Dart` index `0..179` to the directed
triangle-edge index `0..179` in `BringLiftedTriangulation.dedges`. -/
def dartToTriTable : List ℕ :=
  [0, 5, 7, 126, 131, 133, 93, 98, 91, 150, 146, 148, 132, 128, 130, 96, 92, 94, 147, 152,
   145, 3, 8, 1, 90, 95, 97, 144, 149, 151, 6, 2, 4, 129, 134, 127, 156, 161, 154, 24,
   20, 22, 141, 137, 139, 69, 65, 67, 18, 23, 25, 138, 143, 136, 63, 68, 70, 153, 158, 160,
   135, 140, 142, 66, 71, 64, 159, 155, 157, 21, 26, 19, 84, 89, 82, 57, 62, 55, 30, 35,
   28, 171, 176, 178, 54, 59, 61, 33, 29, 31, 177, 173, 175, 87, 83, 85, 27, 32, 34, 174,
   179, 172, 81, 86, 88, 60, 56, 58, 114, 110, 112, 120, 125, 118, 45, 50, 52, 39, 44, 37,
   123, 119, 121, 51, 47, 49, 42, 38, 40, 111, 116, 109, 48, 53, 46, 36, 41, 43, 108, 113,
   115, 117, 122, 124, 9, 14, 16, 102, 107, 100, 168, 164, 166, 72, 77, 79, 99, 104, 106, 162,
   167, 169, 78, 74, 76, 12, 17, 10, 165, 170, 163, 75, 80, 73, 15, 11, 13, 105, 101, 103]

/-- Inverse `180`-entry bijection mapping `BringLiftedTriangulation.dedges` index `0..179` back to
linear `Deg3Dart` index `0..179`. -/
def triToDartTable : List ℕ :=
  [0, 23, 31, 21, 32, 1, 30, 2, 22, 144, 167, 175, 165, 176, 145, 174, 146, 166, 48, 71,
   40, 69, 41, 49, 39, 50, 70, 96, 80, 88, 78, 89, 97, 87, 98, 79, 135, 119, 127, 117,
   128, 136, 126, 137, 118, 114, 134, 124, 132, 125, 115, 123, 116, 133, 84, 77, 106, 75, 107, 85,
   105, 86, 76, 54, 65, 46, 63, 47, 55, 45, 56, 64, 153, 173, 163, 171, 164, 154, 162, 155,
   172, 102, 74, 94, 72, 95, 103, 93, 104, 73, 24, 8, 16, 6, 17, 25, 15, 26, 7, 156,
   149, 178, 147, 179, 157, 177, 158, 148, 138, 131, 109, 129, 110, 139, 108, 140, 130, 141, 113, 121,
   111, 122, 142, 120, 143, 112, 3, 35, 13, 33, 14, 4, 12, 5, 34, 60, 53, 43, 51, 44,
   61, 42, 62, 52, 27, 20, 10, 18, 11, 28, 9, 29, 19, 57, 38, 67, 36, 68, 58, 66,
   59, 37, 159, 170, 151, 168, 152, 160, 150, 161, 169, 81, 101, 91, 99, 92, 82, 90, 83, 100]

lemma a5MulLit_eq_idxOf {m : ℕ} (hm : m < 60) :
    a5MulS5Lit.getD m 0 = a5Perms.idxOf (mulImg (a5Perms.getD m []) [1, 2, 3, 4, 0]) ∧
    a5MulA2Lit.getD m 0 = a5Perms.idxOf (mulImg (a5Perms.getD m []) [1, 0, 3, 2, 4]) := by
  have hnd : a5Perms.Nodup := nodupBool_sound a5Perms_nodupBool
  obtain ⟨hrs5, heqs5⟩ := checkPermGenTable_get a5MulS5_checked hm
  obtain ⟨hra2, heqa2⟩ := checkPermGenTable_get a5MulA2_checked hm
  refine ⟨?_, ?_⟩
  · rw [← heqs5, nodup_idxOf_getD [] hnd (by rw [a5Perms_len60]; exact hrs5)]
  · rw [← heqa2, nodup_idxOf_getD [] hnd (by rw [a5Perms_len60]; exact hra2)]

/-- `O(1)` linear-index version of `deg3_icosahedral_surface.sigma` on `0..179`. -/
def deg3LinearSigmaIdx (k : ℕ) : ℕ :=
  let s := k % 3
  3 * a5MulS5Lit.getD (k / 3) 0 + (if s == 1 then 2 else if s == 2 then 1 else 0)

/-- `O(1)` linear-index version of `deg3_icosahedral_surface.alpha` on `0..179`. -/
def deg3LinearAlphaIdx (k : ℕ) : ℕ :=
  let s := k % 3
  3 * a5MulA2Lit.getD (k / 3) 0 + (if s == 0 then 1 else if s == 1 then 0 else 2)

lemma deg3DartLinearIdx_sigma (d : Deg3Dart) :
    (deg3DartLinearIdx (deg3_icosahedral_surface.sigma d)).val =
      deg3LinearSigmaIdx (deg3DartLinearIdx d).val := by
  rcases d with ⟨g, s⟩
  have hg := icoGroupIdx_lt_60_and_getD g
  have hs := s.isLt
  have hdiv : (3 * a5Perms.idxOf (icoGroupToList g) + s.val) / 3 =
      a5Perms.idxOf (icoGroupToList g) := by omega
  have hmod : (3 * a5Perms.idxOf (icoGroupToList g) + s.val) % 3 = s.val := by omega
  have hmul : icoGroupToList (ico_sigma g) = mulImg (icoGroupToList g) [1, 2, 3, 4, 0] := by
    show icoGroupToList (g * ico_s5) = mulImg (icoGroupToList g) [1, 2, 3, 4, 0]
    rw [icoGroupToList_mul, icoGroupToList_ico_s5]
  have hsw : (Equiv.swap (1 : Fin 3) 2 s).val =
      (if s.val == 1 then 2 else if s.val == 2 then 1 else 0) := by
    fin_cases s <;> decide
  show 3 * a5Perms.idxOf (icoGroupToList (ico_sigma g)) + (Equiv.swap (1 : Fin 3) 2 s).val =
    deg3LinearSigmaIdx (3 * a5Perms.idxOf (icoGroupToList g) + s.val)
  unfold deg3LinearSigmaIdx
  rw [hdiv, hmod, (a5MulLit_eq_idxOf hg.1).1, hg.2, hmul, hsw]

lemma deg3DartLinearIdx_alpha (d : Deg3Dart) :
    (deg3DartLinearIdx (deg3_icosahedral_surface.alpha d)).val =
      deg3LinearAlphaIdx (deg3DartLinearIdx d).val := by
  rcases d with ⟨g, s⟩
  have hg := icoGroupIdx_lt_60_and_getD g
  have hs := s.isLt
  have hdiv : (3 * a5Perms.idxOf (icoGroupToList g) + s.val) / 3 =
      a5Perms.idxOf (icoGroupToList g) := by omega
  have hmod : (3 * a5Perms.idxOf (icoGroupToList g) + s.val) % 3 = s.val := by omega
  have hmul : icoGroupToList (ico_alpha g) = mulImg (icoGroupToList g) [1, 0, 3, 2, 4] := by
    show icoGroupToList (g * ico_a2) = mulImg (icoGroupToList g) [1, 0, 3, 2, 4]
    rw [icoGroupToList_mul, icoGroupToList_ico_a2]
  have hsw : (Equiv.swap (0 : Fin 3) 1 s).val =
      (if s.val == 0 then 1 else if s.val == 1 then 0 else 2) := by
    fin_cases s <;> decide
  show 3 * a5Perms.idxOf (icoGroupToList (ico_alpha g)) + (Equiv.swap (0 : Fin 3) 1 s).val =
    deg3LinearAlphaIdx (3 * a5Perms.idxOf (icoGroupToList g) + s.val)
  unfold deg3LinearAlphaIdx
  rw [hdiv, hmod, (a5MulLit_eq_idxOf hg.1).2, hg.2, hmul, hsw]

/-- Flat literal copy of `BringLiftedTriangulation.dedges` (`180` directed triangle edges), verified
equal to `QOU.Brings.LiftedTriangulation.dedges` once so `htab` never rebuilds `triangles.flatMap` 1,080 times. -/
def dedges180Lit : List (ℕ × ℕ) :=
  [(12, 2), (2, 1), (1, 12), (14, 1), (1, 0), (0, 14), (13, 0), (0, 2), (2, 13), (12, 1),
   (1, 7), (7, 12), (13, 7), (7, 0), (0, 13), (19, 0), (0, 1), (1, 19), (12, 6), (6, 2),
   (2, 12), (18, 2), (2, 0), (0, 18), (14, 0), (0, 6), (6, 14), (12, 5), (5, 6), (6, 12),
   (17, 6), (6, 0), (0, 17), (18, 0), (0, 5), (5, 18), (12, 7), (7, 5), (5, 12), (19, 5),
   (5, 0), (0, 19), (17, 0), (0, 7), (7, 17), (13, 2), (2, 8), (8, 13), (14, 8), (8, 1),
   (1, 14), (20, 1), (1, 2), (2, 20), (13, 3), (3, 7), (7, 13), (15, 7), (7, 1), (1, 15),
   (19, 1), (1, 3), (3, 19), (13, 8), (8, 3), (3, 13), (20, 3), (3, 1), (1, 20), (15, 1),
   (1, 8), (8, 15), (14, 6), (6, 4), (4, 14), (18, 4), (4, 2), (2, 18), (16, 2), (2, 6),
   (6, 16), (14, 4), (4, 8), (8, 14), (16, 8), (8, 2), (2, 16), (20, 2), (2, 4), (4, 20),
   (15, 11), (11, 7), (7, 15), (23, 7), (7, 3), (3, 23), (19, 3), (3, 11), (11, 19), (15, 8),
   (8, 9), (9, 15), (20, 9), (9, 3), (3, 20), (21, 3), (3, 8), (8, 21), (15, 9), (9, 11),
   (11, 15), (21, 11), (11, 3), (3, 21), (23, 3), (3, 9), (9, 23), (16, 6), (6, 10), (10, 16),
   (18, 10), (10, 4), (4, 18), (22, 4), (4, 6), (6, 22), (16, 9), (9, 8), (8, 16), (21, 8),
   (8, 4), (4, 21), (20, 4), (4, 9), (9, 20), (16, 10), (10, 9), (9, 16), (22, 9), (9, 4),
   (4, 22), (21, 4), (4, 10), (10, 21), (17, 10), (10, 6), (6, 17), (22, 6), (6, 5), (5, 22),
   (18, 5), (5, 10), (10, 18), (17, 7), (7, 11), (11, 17), (19, 11), (11, 5), (5, 19), (23, 5),
   (5, 7), (7, 23), (17, 11), (11, 10), (10, 17), (23, 10), (10, 5), (5, 23), (22, 5), (5, 11),
   (11, 22), (21, 10), (10, 11), (11, 21), (22, 11), (11, 9), (9, 22), (23, 9), (9, 10), (10, 23)]

/-- Precomputed `180`-entry opposite-edge involution table on `dedges180Lit`, verified equal to
`liftedTriAlphaIdx` on `0..179`. -/
def liftedAlphaLit : List ℕ :=
  [20, 52, 9, 50, 16, 24, 14, 22, 45, 2, 58, 36, 56, 43, 6, 41, 4, 60, 29, 79,
   0, 77, 7, 33, 5, 31, 72, 38, 148, 18, 146, 25, 42, 23, 40, 150, 11, 160, 27, 158,
   34, 15, 32, 13, 153, 8, 85, 63, 83, 70, 3, 68, 1, 87, 65, 94, 12, 92, 10, 69,
   17, 67, 96, 47, 106, 54, 104, 61, 51, 59, 49, 99, 26, 124, 81, 122, 88, 21, 86, 19,
   117, 74, 130, 48, 128, 46, 78, 53, 76, 132, 110, 154, 57, 161, 55, 114, 62, 112, 156, 71,
   127, 108, 134, 115, 66, 113, 64, 129, 101, 175, 90, 173, 97, 105, 95, 103, 177, 80, 145, 135,
   152, 142, 75, 140, 73, 147, 137, 100, 84, 107, 82, 141, 89, 139, 102, 119, 178, 126, 176, 133,
   123, 131, 121, 171, 164, 118, 30, 125, 28, 168, 35, 166, 120, 44, 91, 162, 98, 169, 39, 167,
   37, 93, 155, 172, 144, 179, 151, 159, 149, 157, 174, 143, 163, 111, 170, 109, 138, 116, 136, 165]

/-- Flat literal copy of `BringLiftedTriangulation.edges` (`90` undirected edges), verified equal
once so `checkTriIso180` checks edge membership in `O(90)` without calling `eraseDups` 180 times. -/
def edges90Lit : List (ℕ × ℕ) :=
  [(1, 12), (0, 14), (0, 2), (2, 13), (1, 7), (7, 12), (0, 13), (0, 1), (1, 19), (2, 12),
   (0, 18), (0, 6), (6, 14), (5, 6), (6, 12), (0, 17), (0, 5), (5, 18), (5, 12), (0, 19),
   (0, 7), (7, 17), (2, 8), (8, 13), (1, 14), (1, 2), (2, 20), (3, 7), (7, 13), (1, 15),
   (1, 3), (3, 19), (3, 13), (1, 20), (1, 8), (8, 15), (4, 14), (2, 18), (2, 6), (6, 16),
   (4, 8), (8, 14), (2, 16), (2, 4), (4, 20), (7, 15), (3, 23), (3, 11), (11, 19), (8, 9),
   (9, 15), (3, 20), (3, 8), (8, 21), (9, 11), (11, 15), (3, 21), (3, 9), (9, 23), (6, 10),
   (10, 16), (4, 18), (4, 6), (6, 22), (8, 16), (4, 21), (4, 9), (9, 20), (9, 16), (4, 22),
   (4, 10), (10, 21), (6, 17), (5, 22), (5, 10), (10, 18), (7, 11), (11, 17), (5, 19), (5, 7),
   (7, 23), (10, 17), (5, 23), (5, 11), (11, 22), (10, 11), (11, 21), (9, 22), (9, 10), (10, 23)]

/-- Concrete edge-reversal involution `(u, v) ↦ (v, u)` on `BringLiftedTriangulation.dedges`. -/
def liftedTriAlphaIdx (k : ℕ) : ℕ :=
  let e := QOU.Brings.LiftedTriangulation.dedges.getD k (0, 0)
  QOU.Brings.LiftedTriangulation.dedges.idxOf (e.2, e.1)

/-- Concrete face `3`-cycle advancing around each oriented triangle in
`BringLiftedTriangulation.triangles`: `(3 * t + r) ↦ 3 * t + (r + 1) % 3`. -/
def liftedTriFaceIdx (k : ℕ) : ℕ :=
  3 * (k / 3) + (k + 1) % 3

/-- Concrete vertex-rotation operator `σ_tri = φ_tri ∘ α_tri` on `BringLiftedTriangulation.dedges`. -/
def liftedTriSigmaIdx (k : ℕ) : ℕ :=
  liftedTriFaceIdx (liftedTriAlphaIdx k)

lemma dedges180Lit_eq_and_alpha :
    dedges180Lit = QOU.Brings.LiftedTriangulation.dedges ∧
    edges90Lit = QOU.Brings.LiftedTriangulation.edges ∧
    dedges180Lit.length = 180 ∧
    nodupBool dedges180Lit = true ∧
    ((List.range 180).all fun m =>
      let ak := liftedAlphaLit.getD m 0
      let e := dedges180Lit.getD m (0, 0)
      ak < 180 && dedges180Lit.getD ak (0, 0) == (e.2, e.1)) = true := by
  have hd : (dedges180Lit == QOU.Brings.LiftedTriangulation.dedges) = true := by decide +kernel
  have he : (edges90Lit == QOU.Brings.LiftedTriangulation.edges) = true := by decide +kernel
  have hl : (dedges180Lit.length == 180) = true := by decide +kernel
  exact ⟨beq_iff_eq.mp hd, beq_iff_eq.mp he, beq_iff_eq.mp hl,
    by decide +kernel, by decide +kernel⟩

lemma liftedAlphaLit_eq_liftedTriAlphaIdx {m : ℕ} (hm : m < 180) :
    liftedAlphaLit.getD m 0 = liftedTriAlphaIdx m := by
  obtain ⟨heq, _, hlen, hndb, hall⟩ := dedges180Lit_eq_and_alpha
  have hnd : dedges180Lit.Nodup := nodupBool_sound hndb
  have hm' := (List.all_eq_true.mp hall) m (List.mem_range.mpr hm)
  simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hm'
  unfold liftedTriAlphaIdx
  dsimp only
  rw [← heq, ← hm'.2, nodup_idxOf_getD (0, 0) hnd (by rw [hlen]; exact hm'.1)]

def checkTriIso180 (de ed : List (ℕ × ℕ)) (al d2t : List ℕ) : Bool :=
  (List.range 180).all fun k =>
    let s := k % 3
    let ksig := deg3LinearSigmaIdx k
    let kalp := deg3LinearAlphaIdx k
    let kfac := deg3LinearSigmaIdx kalp
    let tk := d2t.getD k 0
    let tsig := d2t.getD ksig 0
    let talp := d2t.getD kalp 0
    let tfac := d2t.getD kfac 0
    let ak := al.getD tk 0
    let e1 := de.getD tk (0, 0)
    let tailV := e1.1
    let tailNext := (de.getD tsig (0, 0)).1
    tk < 180 && talp < 180 &&
    tsig == liftedTriFaceIdx ak &&
    talp == ak &&
    tfac == liftedTriFaceIdx tk &&
    tailNext == tailV &&
    (if s == 0 then 12 <= tailV && tailV < 24 else tailV < 12) &&
    ed.contains (min e1.1 e1.2, max e1.1 e1.2) &&
    tk / 3 == tfac / 3

/-- Bijection `Fin 180 → Fin 180` induced by `dartToTriTable`. -/
def linearDartToTriFin (k : Fin 180) : Fin 180 :=
  ⟨dartToTriTable.getD k.val 0, by
    have hlt : ((List.range 180).all fun m => dartToTriTable.getD m 0 < 180) = true := by
      decide +kernel
    rw [List.all_eq_true] at hlt
    exact of_decide_eq_true (hlt k.val (List.mem_range.mpr k.isLt))⟩

lemma linearDartToTriFin_bijective : Function.Bijective linearDartToTriFin := by
  have hinv :
      ((List.range 180).all fun m =>
        triToDartTable.getD (dartToTriTable.getD m 0) 0 == m &&
        dartToTriTable.getD (triToDartTable.getD m 0) 0 == m) = true := by
    decide +kernel
  rw [List.all_eq_true] at hinv
  refine (Fintype.bijective_iff_injective_and_card linearDartToTriFin).mpr ⟨?_, rfl⟩
  intro a b hab
  have ha := hinv a.val (List.mem_range.mpr a.isLt)
  have hb := hinv b.val (List.mem_range.mpr b.isLt)
  simp only [Bool.and_eq_true, beq_iff_eq] at ha hb
  have hval : dartToTriTable.getD a.val 0 = dartToTriTable.getD b.val 0 := congrArg Fin.val hab
  apply Fin.ext
  calc
    a.val = triToDartTable.getD (dartToTriTable.getD a.val 0) 0 := ha.1.symm
    _ = triToDartTable.getD (dartToTriTable.getD b.val 0) 0 := by rw [hval]
    _ = b.val := hb.1

/-- Forward bijection `Deg3Dart → Fin 180` sending `(g, s) ∈ A₅ × Fin 3` to its directed triangle
edge in `BringLiftedTriangulation.dedges`. -/
def deg3DartToLiftedDedge (d : Deg3Dart) : Fin 180 :=
  linearDartToTriFin (deg3DartLinearIdx d)

/-- **Explicit Ribbon-Triangulation Isomorphism (`qou-lt24`).**
`deg3DartToLiftedDedge` is a bijection (`Function.Bijective`) between the `180` darts of
`QOU.BringsSurface.IcosahedralBranchedCoversG2.deg3_icosahedral_surface` (`IcoGroup × Fin 3`) and
the `180` directed triangle edges `Fin 180` (`QOU.Brings.LiftedTriangulation.dedges`) intertwining
vertex rotation `sigma`, edge involution `alpha`, and oriented triangular face `3`-cycle
`sigma * alpha`, while preserving the `12 + 12` ramified/unramified vertex split, the `90`
undirected edges, and the `60` oriented triangles. -/
theorem lifted_triangulation_isomorphic_to_deg3_icosahedral_surface :
    Function.Bijective deg3DartToLiftedDedge ∧
    (∀ d : Deg3Dart,
      (deg3DartToLiftedDedge (deg3_icosahedral_surface.sigma d)).val =
        liftedTriSigmaIdx (deg3DartToLiftedDedge d).val) ∧
    (∀ d : Deg3Dart,
      (deg3DartToLiftedDedge (deg3_icosahedral_surface.alpha d)).val =
        liftedTriAlphaIdx (deg3DartToLiftedDedge d).val) ∧
    (∀ d : Deg3Dart,
      (deg3DartToLiftedDedge
        ((deg3_icosahedral_surface.sigma * deg3_icosahedral_surface.alpha) d)).val =
        liftedTriFaceIdx (deg3DartToLiftedDedge d).val) ∧
    (∀ d : Deg3Dart,
      let tailV :=
        (QOU.Brings.LiftedTriangulation.dedges.getD (deg3DartToLiftedDedge d).val (0, 0)).1
      let tailNext :=
        (QOU.Brings.LiftedTriangulation.dedges.getD
          (deg3DartToLiftedDedge (deg3_icosahedral_surface.sigma d)).val (0, 0)).1
      tailNext = tailV ∧ (if d.2.val = 0 then 12 ≤ tailV ∧ tailV < 24 else tailV < 12)) ∧
    (∀ d : Deg3Dart,
      let e1 := QOU.Brings.LiftedTriangulation.dedges.getD (deg3DartToLiftedDedge d).val (0, 0)
      let e2 := QOU.Brings.LiftedTriangulation.dedges.getD
        (deg3DartToLiftedDedge (deg3_icosahedral_surface.alpha d)).val (0, 0)
      (min e1.1 e1.2, max e1.1 e1.2) = (min e2.1 e2.2, max e2.1 e2.2) ∧
        QOU.Brings.LiftedTriangulation.edges.contains (min e1.1 e1.2, max e1.1 e1.2) = true) ∧
    (∀ d : Deg3Dart,
      (deg3DartToLiftedDedge d).val / 3 =
        (deg3DartToLiftedDedge
          ((deg3_icosahedral_surface.sigma * deg3_icosahedral_surface.alpha) d)).val / 3) := by
  have htab : checkTriIso180 dedges180Lit edges90Lit liftedAlphaLit dartToTriTable = true := by
    decide +kernel
  unfold checkTriIso180 at htab
  rw [List.all_eq_true] at htab
  obtain ⟨hdedges_eq, hedges_eq, _, _, halpha_all⟩ := dedges180Lit_eq_and_alpha
  have hbij : Function.Bijective deg3DartToLiftedDedge :=
    linearDartToTriFin_bijective.comp deg3DartLinearIdx_bijective
  refine ⟨hbij, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro d
    have hk := htab (deg3DartLinearIdx d).val (List.mem_range.mpr (deg3DartLinearIdx d).isLt)
    simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hk
    unfold deg3DartToLiftedDedge linearDartToTriFin liftedTriSigmaIdx
    dsimp only
    rw [deg3DartLinearIdx_sigma, ← liftedAlphaLit_eq_liftedTriAlphaIdx hk.1.1.1.1.1.1.1.1]
    exact hk.1.1.1.1.1.1.2
  · intro d
    have hk := htab (deg3DartLinearIdx d).val (List.mem_range.mpr (deg3DartLinearIdx d).isLt)
    simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hk
    unfold deg3DartToLiftedDedge linearDartToTriFin
    dsimp only
    rw [deg3DartLinearIdx_alpha, ← liftedAlphaLit_eq_liftedTriAlphaIdx hk.1.1.1.1.1.1.1.1]
    exact hk.1.1.1.1.1.2
  · intro d
    have hk := htab (deg3DartLinearIdx d).val (List.mem_range.mpr (deg3DartLinearIdx d).isLt)
    simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hk
    unfold deg3DartToLiftedDedge linearDartToTriFin
    dsimp only
    have hcomp :
        (deg3DartLinearIdx
          ((deg3_icosahedral_surface.sigma * deg3_icosahedral_surface.alpha) d)).val =
          deg3LinearSigmaIdx (deg3LinearAlphaIdx (deg3DartLinearIdx d).val) := by
      show (deg3DartLinearIdx
        (deg3_icosahedral_surface.sigma (deg3_icosahedral_surface.alpha d))).val = _
      rw [deg3DartLinearIdx_sigma, deg3DartLinearIdx_alpha]
    rw [hcomp]
    exact hk.1.1.1.1.2
  · intro d
    have hk := htab (deg3DartLinearIdx d).val (List.mem_range.mpr (deg3DartLinearIdx d).isLt)
    simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hk
    have hmod : (deg3DartLinearIdx d).val % 3 = d.2.val := by
      have hs := d.2.isLt
      unfold deg3DartLinearIdx
      dsimp only
      omega
    unfold deg3DartToLiftedDedge linearDartToTriFin
    dsimp only
    rw [← hdedges_eq, deg3DartLinearIdx_sigma]
    refine ⟨hk.1.1.1.2, ?_⟩
    have hbranch := hk.1.1.2
    rw [hmod] at hbranch
    by_cases hs0 : d.2.val = 0
    · rw [hs0] at hbranch ⊢
      simp only [↓reduceIte, Bool.and_eq_true, decide_eq_true_eq] at hbranch ⊢
      exact hbranch
    · rw [if_neg hs0] at hbranch ⊢
      exact of_decide_eq_true hbranch
  · intro d
    have hk := htab (deg3DartLinearIdx d).val (List.mem_range.mpr (deg3DartLinearIdx d).isLt)
    simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hk
    unfold deg3DartToLiftedDedge linearDartToTriFin
    dsimp only
    rw [deg3DartLinearIdx_alpha, ← hdedges_eq, ← hedges_eq]
    set tk := dartToTriTable.getD (deg3DartLinearIdx d).val 0
    set talp := dartToTriTable.getD (deg3LinearAlphaIdx (deg3DartLinearIdx d).val) 0
    have htk_lt : tk < 180 := hk.1.1.1.1.1.1.1.1
    have htalp_eq : talp = liftedAlphaLit.getD tk 0 := hk.1.1.1.1.1.2
    have halpha_tk := (List.all_eq_true.mp halpha_all) tk (List.mem_range.mpr htk_lt)
    simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at halpha_tk
    set e1 := dedges180Lit.getD tk (0, 0)
    set e2 := dedges180Lit.getD talp (0, 0)
    have he2_eq : e2 = (e1.2, e1.1) := by
      show dedges180Lit.getD talp (0, 0) = (e1.2, e1.1)
      rw [htalp_eq]
      exact halpha_tk.2
    have hminmax : (min e1.1 e1.2, max e1.1 e1.2) = (min e2.1 e2.2, max e2.1 e2.2) := by
      rw [he2_eq]; dsimp only; rw [Nat.min_comm, Nat.max_comm]
    exact ⟨hminmax, hk.1.2⟩
  · intro d
    have hk := htab (deg3DartLinearIdx d).val (List.mem_range.mpr (deg3DartLinearIdx d).isLt)
    simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hk
    unfold deg3DartToLiftedDedge linearDartToTriFin
    dsimp only
    have hcomp :
        (deg3DartLinearIdx
          ((deg3_icosahedral_surface.sigma * deg3_icosahedral_surface.alpha) d)).val =
          deg3LinearSigmaIdx (deg3LinearAlphaIdx (deg3DartLinearIdx d).val) := by
      show (deg3DartLinearIdx
        (deg3_icosahedral_surface.sigma (deg3_icosahedral_surface.alpha d))).val = _
      rw [deg3DartLinearIdx_sigma, deg3DartLinearIdx_alpha]
    rw [hcomp]
    exact hk.2

end LiftedTriangulationDartIsomorphism

/-! ## Part III — `qou-t5wl`: Stage-`T2` `[CommRing R]` Graph Proof of the Hecke Regular Representation & Basis Theorem -/

section GraphHeckeRegularBasis

/-- Kronecker delta basis function `δ_x : X → R` at vertex `x : X` over `[CommRing R]`. -/
def deltaFn {X R : Type*} [DecidableEq X] [CommRing R] (x : X) : X → R :=
  fun y => if y = x then 1 else 0

/-- **Edge-Local `2 × 2` Iwahori–Hecke Regular Operator (`qou-t5wl`).** -/
def graphHeckeOp {X R : Type*} [CommRing R] (s : X → X) (up : X → Bool) (h : R)
    (f : X → R) : X → R :=
  fun w => if up w then f (s w) else f (s w) + h * f w

/-- `graphHeckeOp` is strictly `R`-linear on `X → R` over any `[CommRing R]` (`0` `Module` imports). -/
theorem graphHeckeOp_linear
    {X R : Type*} [CommRing R] (s : X → X) (up : X → Bool) (h a b : R) (f g : X → R) :
    graphHeckeOp s up h (fun w => a * f w + b * g w) =
      fun w => a * graphHeckeOp s up h f w + b * graphHeckeOp s up h g w := by
  funext w
  unfold graphHeckeOp
  cases up w <;> (simp; try ring)

/-- Action of `graphHeckeOp` on a basis delta `δ_u` going UP in length (`up u = true`):
`T(δ_u) = δ_{s u}`. -/
theorem graphHeckeOp_delta_up
    {X R : Type*} [DecidableEq X] [CommRing R]
    (s : X → X) (up : X → Bool) (h : R)
    (hinv : ∀ w : X, s (s w) = w) (hflip : ∀ w : X, up (s w) = !up w)
    {u : X} (hup : up u = true) :
    graphHeckeOp s up h (deltaFn u) = deltaFn (s u) := by
  funext w
  unfold graphHeckeOp deltaFn
  by_cases hwu : s w = u
  · have hw_eq : w = s u := by rw [← hwu, hinv]
    have hup_w : up w = false := by rw [hw_eq, hflip, hup]; rfl
    have hw_ne_u : w ≠ u := by
      intro heq
      rw [heq, hup] at hup_w
      cases hup_w
    rw [if_neg (by rw [hup_w]; decide), if_pos hwu, if_neg hw_ne_u, if_pos hw_eq]
    ring
  · have hw_ne_su : w ≠ s u := by
      intro heq
      apply hwu
      rw [heq, hinv]
    by_cases hweq : w = u
    · rw [hweq] at hwu hw_ne_su ⊢
      rw [if_pos hup, if_neg hwu, if_neg hw_ne_su]
    · cases hupw : up w
      · rw [if_neg (by decide), if_neg hwu, if_neg hweq, if_neg hw_ne_su]
        ring
      · rw [if_pos rfl, if_neg hwu, if_neg hw_ne_su]

/-- Action of `graphHeckeOp` on a basis delta `δ_v` going DOWN in length (`up v = false`):
`T(δ_v) = δ_{s v} + h • δ_v`. -/
theorem graphHeckeOp_delta_down
    {X R : Type*} [DecidableEq X] [CommRing R]
    (s : X → X) (up : X → Bool) (h : R)
    (hinv : ∀ w : X, s (s w) = w) (hflip : ∀ w : X, up (s w) = !up w)
    {v : X} (hdown : up v = false) :
    graphHeckeOp s up h (deltaFn v) = fun w => deltaFn (s v) w + h * deltaFn v w := by
  funext w
  unfold graphHeckeOp deltaFn
  by_cases hwv : w = v
  · have hsv_ne : s v ≠ v := by
      intro heq
      have hf := hflip v
      rw [heq, hdown] at hf
      cases hf
    have hv_ne_sv : v ≠ s v := Ne.symm hsv_ne
    rw [hwv, if_neg (by rw [hdown]; decide), if_neg hsv_ne, if_pos rfl, if_neg hv_ne_sv]
  · by_cases hswv : s w = v
    · have hw_eq : w = s v := by rw [← hswv, hinv]
      have hup_w : up w = true := by rw [hw_eq, hflip, hdown]; rfl
      rw [if_pos hup_w, if_pos hswv, if_pos hw_eq, if_neg hwv]
      ring
    · have hw_ne_sv : w ≠ s v := by
        intro heq
        apply hswv
        rw [heq, hinv]
      cases hupw : up w
      · rw [if_neg (by decide), if_neg hswv, if_neg hwv, if_neg hw_ne_sv]
      · rw [if_pos rfl, if_neg hswv, if_neg hw_ne_sv, if_neg hwv]
        ring

/-- **Graph-Local Quadratic Hecke Relation `T² = h T + 1` (`qou-t5wl`).** -/
theorem graphHeckeOp_quadratic
    {X R : Type*} [CommRing R]
    (s : X → X) (up : X → Bool) (h : R)
    (hinv : ∀ w : X, s (s w) = w) (hflip : ∀ w : X, up (s w) = !up w)
    (f : X → R) :
    graphHeckeOp s up h (graphHeckeOp s up h f) =
      fun w => h * graphHeckeOp s up h f w + f w := by
  funext w
  unfold graphHeckeOp
  have hf := hflip w
  cases hup : up w
  · rw [hup] at hf
    simp [hf, hinv]
    ring
  · rw [hup] at hf
    simp [hf, hinv]
    ring

/-- **Graph-Local Square Far-Commutativity `T_i T_j = T_j T_i` (`qou-t5wl`).** -/
theorem graphHeckeOp_square_comm
    {X R : Type*} [CommRing R]
    (si sj : X → X) (upi upj : X → Bool) (h : R)
    (hcomm : ∀ w : X, si (sj w) = sj (si w))
    (hupi : ∀ w : X, upi (sj w) = upi w)
    (hupj : ∀ w : X, upj (si w) = upj w)
    (f : X → R) :
    graphHeckeOp si upi h (graphHeckeOp sj upj h f) =
      graphHeckeOp sj upj h (graphHeckeOp si upi h f) := by
  funext w
  unfold graphHeckeOp
  rw [hupi w, hupj w]
  cases upi w <;> cases upj w <;> (simp [hcomm]; try ring)

/-- Local directed Coxeter hexagon witness at vertex `w : X`. -/
def IsOnDirectedHexagon {X : Type*} (si sj : X → X) (upi upj : X → Bool) (b w : X) : Prop :=
  let u1 := si b
  let v1 := sj b
  let u2 := sj u1
  let v2 := si v1
  let t := si u2
  si u1 = b ∧ sj v1 = b ∧
  sj u2 = u1 ∧ si v2 = v1 ∧
  si t = u2 ∧ sj v2 = t ∧ sj t = v2 ∧
  upi b = true ∧ upj b = true ∧
  upi u1 = false ∧ upj u1 = true ∧
  upi v1 = true ∧ upj v1 = false ∧
  upi u2 = true ∧ upj u2 = false ∧
  upi v2 = false ∧ upj v2 = true ∧
  upi t = false ∧ upj t = false ∧
  (w = b ∨ w = u1 ∨ w = v1 ∨ w = u2 ∨ w = v2 ∨ w = t)

lemma graphHeckeOp_of_up {X R : Type*} [CommRing R] (s : X → X) (up : X → Bool) (h : R)
    (f : X → R) {x : X} (hx : up x = true) :
    graphHeckeOp s up h f x = f (s x) := by
  simp [graphHeckeOp, hx]

lemma graphHeckeOp_of_down {X R : Type*} [CommRing R] (s : X → X) (up : X → Bool) (h : R)
    (f : X → R) {x : X} (hx : up x = false) :
    graphHeckeOp s up h f x = f (s x) + h * f x := by
  simp [graphHeckeOp, hx]

/-- **Graph-Local Hexagon Braid Relation `T_i T_j T_i = T_j T_i T_j` (`qou-t5wl`).** -/
theorem graphHeckeOp_hexagon_braid
    {X R : Type*} [CommRing R]
    (si sj : X → X) (upi upj : X → Bool) (h : R)
    (hhex : ∀ w : X, ∃ b : X, IsOnDirectedHexagon si sj upi upj b w)
    (f : X → R) :
    graphHeckeOp si upi h (graphHeckeOp sj upj h (graphHeckeOp si upi h f)) =
      graphHeckeOp sj upj h (graphHeckeOp si upi h (graphHeckeOp sj upj h f)) := by
  funext w
  obtain ⟨b, hsib, hsjb, hsju2, hsiv2, hsit, hsjv2, hsjt,
    hupib, hupjb, hupiu1, hupju1, hupiv1, hupjv1, hupiu2, hupju2, hupiv2, hupjv2,
    hupit, hupjt, hw⟩ := hhex w
  set u1 := si b
  set v1 := sj b
  set u2 := sj u1
  set v2 := si v1
  set t := si u2
  have du1 : si b = u1 := rfl
  have dv1 : sj b = v1 := rfl
  have du2 : sj u1 = u2 := rfl
  have dv2 : si v1 = v2 := rfl
  have dt : si u2 = t := rfl
  have h1i_b : graphHeckeOp si upi h f b = f u1 := by
    rw [graphHeckeOp_of_up _ _ _ _ hupib, du1]
  have h1i_u1 : graphHeckeOp si upi h f u1 = f b + h * f u1 := by
    rw [graphHeckeOp_of_down _ _ _ _ hupiu1, hsib]
  have h1i_v1 : graphHeckeOp si upi h f v1 = f v2 := by
    rw [graphHeckeOp_of_up _ _ _ _ hupiv1, dv2]
  have h1i_u2 : graphHeckeOp si upi h f u2 = f t := by
    rw [graphHeckeOp_of_up _ _ _ _ hupiu2, dt]
  have h1i_v2 : graphHeckeOp si upi h f v2 = f v1 + h * f v2 := by
    rw [graphHeckeOp_of_down _ _ _ _ hupiv2, hsiv2]
  have h1i_t : graphHeckeOp si upi h f t = f u2 + h * f t := by
    rw [graphHeckeOp_of_down _ _ _ _ hupit, hsit]
  have h2ji_b : graphHeckeOp sj upj h (graphHeckeOp si upi h f) b = f v2 := by
    rw [graphHeckeOp_of_up _ _ _ _ hupjb, dv1, h1i_v1]
  have h2ji_u1 : graphHeckeOp sj upj h (graphHeckeOp si upi h f) u1 = f t := by
    rw [graphHeckeOp_of_up _ _ _ _ hupju1, du2, h1i_u2]
  have h2ji_v1 : graphHeckeOp sj upj h (graphHeckeOp si upi h f) v1 = f u1 + h * f v2 := by
    rw [graphHeckeOp_of_down _ _ _ _ hupjv1, hsjb, h1i_b, h1i_v1]
  have h2ji_u2 :
      graphHeckeOp sj upj h (graphHeckeOp si upi h f) u2 = (f b + h * f u1) + h * f t := by
    rw [graphHeckeOp_of_down _ _ _ _ hupju2, hsju2, h1i_u1, h1i_u2]
  have h2ji_v2 : graphHeckeOp sj upj h (graphHeckeOp si upi h f) v2 = f u2 + h * f t := by
    rw [graphHeckeOp_of_up _ _ _ _ hupjv2, hsjv2, h1i_t]
  have h2ji_t :
      graphHeckeOp sj upj h (graphHeckeOp si upi h f) t =
        (f v1 + h * f v2) + h * (f u2 + h * f t) := by
    rw [graphHeckeOp_of_down _ _ _ _ hupjt, hsjt, h1i_v2, h1i_t]
  have h1j_b : graphHeckeOp sj upj h f b = f v1 := by
    rw [graphHeckeOp_of_up _ _ _ _ hupjb, dv1]
  have h1j_v1 : graphHeckeOp sj upj h f v1 = f b + h * f v1 := by
    rw [graphHeckeOp_of_down _ _ _ _ hupjv1, hsjb]
  have h1j_u1 : graphHeckeOp sj upj h f u1 = f u2 := by
    rw [graphHeckeOp_of_up _ _ _ _ hupju1, du2]
  have h1j_v2 : graphHeckeOp sj upj h f v2 = f t := by
    rw [graphHeckeOp_of_up _ _ _ _ hupjv2, hsjv2]
  have h1j_u2 : graphHeckeOp sj upj h f u2 = f u1 + h * f u2 := by
    rw [graphHeckeOp_of_down _ _ _ _ hupju2, hsju2]
  have h1j_t : graphHeckeOp sj upj h f t = f v2 + h * f t := by
    rw [graphHeckeOp_of_down _ _ _ _ hupjt, hsjt]
  have h2ij_b : graphHeckeOp si upi h (graphHeckeOp sj upj h f) b = f u2 := by
    rw [graphHeckeOp_of_up _ _ _ _ hupib, du1, h1j_u1]
  have h2ij_v1 : graphHeckeOp si upi h (graphHeckeOp sj upj h f) v1 = f t := by
    rw [graphHeckeOp_of_up _ _ _ _ hupiv1, dv2, h1j_v2]
  have h2ij_u1 : graphHeckeOp si upi h (graphHeckeOp sj upj h f) u1 = f v1 + h * f u2 := by
    rw [graphHeckeOp_of_down _ _ _ _ hupiu1, hsib, h1j_b, h1j_u1]
  have h2ij_v2 :
      graphHeckeOp si upi h (graphHeckeOp sj upj h f) v2 = (f b + h * f v1) + h * f t := by
    rw [graphHeckeOp_of_down _ _ _ _ hupiv2, hsiv2, h1j_v1, h1j_v2]
  have h2ij_u2 : graphHeckeOp si upi h (graphHeckeOp sj upj h f) u2 = f v2 + h * f t := by
    rw [graphHeckeOp_of_up _ _ _ _ hupiu2, dt, h1j_t]
  have h2ij_t :
      graphHeckeOp si upi h (graphHeckeOp sj upj h f) t =
        (f u1 + h * f u2) + h * (f v2 + h * f t) := by
    rw [graphHeckeOp_of_down _ _ _ _ hupit, hsit, h1j_u2, h1j_t]
  rcases hw with rfl | rfl | rfl | rfl | rfl | rfl
  · rw [graphHeckeOp_of_up _ _ _ _ hupib, du1, h2ji_u1,
      graphHeckeOp_of_up _ _ _ _ hupjb, dv1, h2ij_v1]
  · rw [graphHeckeOp_of_down _ _ _ _ hupiu1, hsib, h2ji_b, h2ji_u1,
      graphHeckeOp_of_up _ _ _ _ hupju1, du2, h2ij_u2]
  · rw [graphHeckeOp_of_up _ _ _ _ hupiv1, dv2, h2ji_v2,
      graphHeckeOp_of_down _ _ _ _ hupjv1, hsjb, h2ij_b, h2ij_v1]
  · rw [graphHeckeOp_of_up _ _ _ _ hupiu2, dt, h2ji_t,
      graphHeckeOp_of_down _ _ _ _ hupju2, hsju2, h2ij_u1, h2ij_u2]
    ring
  · rw [graphHeckeOp_of_down _ _ _ _ hupiv2, hsiv2, h2ji_v1, h2ji_v2,
      graphHeckeOp_of_up _ _ _ _ hupjv2, hsjv2, h2ij_t]
    ring
  · rw [graphHeckeOp_of_down _ _ _ _ hupit, hsit, h2ji_u2, h2ji_t,
      graphHeckeOp_of_down _ _ _ _ hupjt, hsjt, h2ij_v2, h2ij_t]
    ring

/-- Left-to-right composition of generator words `[i₁, i₂, …, iₖ]`. -/
def graphHeckeWord {X R : Type*} [CommRing R]
    (s : ℕ → X → X) (up : ℕ → X → Bool) (h : R) : List ℕ → (X → R) → (X → R)
  | [], f => f
  | i :: rest, f => graphHeckeWord s up h rest (graphHeckeOp (s i) (up i) h f)

/-- Cayley walk endpoint `e ↦ s_{iₖ}(⋯(s_{i₁} e))` of a generator word. -/
def walkEnd {X : Type*} (s : ℕ → X → X) : X → List ℕ → X
  | x, [] => x
  | x, i :: rest => walkEnd s (s i x) rest

/-- Predicate stating that every step of `word` starting at `x : X` goes strictly UP in length. -/
def IsReducedWalk {X : Type*} (s : ℕ → X → X) (up : ℕ → X → Bool) : X → List ℕ → Prop
  | _, [] => True
  | x, i :: rest => up i x = true ∧ IsReducedWalk s up (s i x) rest

/-- Executable boolean version of `IsReducedWalk` for fast kernel checks on finite Coxeter graphs. -/
def isReducedWalkBool {X : Type*} (s : ℕ → X → X) (up : ℕ → X → Bool) : X → List ℕ → Bool
  | _, [] => true
  | x, i :: rest => up i x && isReducedWalkBool s up (s i x) rest

lemma isReducedWalkBool_sound {X : Type*} (s : ℕ → X → X) (up : ℕ → X → Bool) :
    ∀ (wd : List ℕ) (x : X), isReducedWalkBool s up x wd = true → IsReducedWalk s up x wd
  | [], _, _ => trivial
  | i :: rest, x, hx => by
    simp only [isReducedWalkBool, Bool.and_eq_true] at hx
    exact ⟨hx.1, isReducedWalkBool_sound s up rest (s i x) hx.2⟩

/-- **Key Identity-Evaluation Lemma `T_w(δ_e) = δ_{end(w)}` (`qou-t5wl`).** -/
theorem graphHeckeWord_delta_of_reduced
    {X R : Type*} [DecidableEq X] [CommRing R]
    (s : ℕ → X → X) (up : ℕ → X → Bool) (h : R)
    (hinv : ∀ i w, s i (s i w) = w)
    (hflip : ∀ i w, up i (s i w) = !up i w) :
    ∀ (word : List ℕ) (x : X),
      IsReducedWalk s up x word →
      graphHeckeWord s up h word (deltaFn x) = deltaFn (walkEnd s x word)
  | [], _, _ => rfl
  | i :: rest, x, ⟨hup, hrest⟩ => by
    simp only [graphHeckeWord, walkEnd]
    rw [graphHeckeOp_delta_up (s i) (up i) h (hinv i) (hflip i) hup]
    exact graphHeckeWord_delta_of_reduced s up h hinv hflip rest (s i x) hrest

/-- **Universal `R`-Linear Independence of Reduced-Word Hecke Operators (`qou-t5wl`).** -/
theorem graphHeckeWord_linear_independent
    {X R : Type*} [DecidableEq X] [CommRing R]
    (s : ℕ → X → X) (up : ℕ → X → Bool) (h : R)
    (hinv : ∀ i w, s i (s i w) = w)
    (hflip : ∀ i w, up i (s i w) = !up i w)
    {m : ℕ} (e : X) (words : Fin m → List ℕ)
    (hred : ∀ k : Fin m, IsReducedWalk s up e (words k))
    (hinj : Function.Injective (fun k : Fin m => walkEnd s e (words k)))
    (c : Fin m → R)
    (hrel : ∀ (f : X → R) (w : X),
      (Finset.univ.sum fun k : Fin m => c k * graphHeckeWord s up h (words k) f w) = 0) :
    ∀ j : Fin m, c j = 0 := by
  intro j
  have heval := hrel (deltaFn e) (walkEnd s e (words j))
  have hterm :
      (Finset.univ.sum fun k : Fin m =>
        c k * graphHeckeWord s up h (words k) (deltaFn e) (walkEnd s e (words j))) = c j := by
    have hcongr :
        ∀ k : Fin m,
          c k * graphHeckeWord s up h (words k) (deltaFn e) (walkEnd s e (words j)) =
            if k = j then c j else 0 := by
      intro k
      rw [graphHeckeWord_delta_of_reduced s up h hinv hflip (words k) e (hred k)]
      unfold deltaFn
      by_cases hkj : k = j
      · subst hkj; simp
      · have hne : walkEnd s e (words j) ≠ walkEnd s e (words k) := fun hEq =>
          hkj (hinj hEq.symm)
        simp [hkj, hne]
    simp_rw [hcongr]
    simp
  rwa [hterm] at heval

/-! ### Concrete Instantiation on the `24`-Vertex `S₄` Bring Permutohedron (`H₄(R, h)`) -/

/-- Adjacent transposition `s_i` (`i ∈ {0, 1, 2}`, clamped to `0` for `i ≥ 3`) on `Fin 24`. -/
def sPermS4 (i : ℕ) (w : Fin 24) : Fin 24 :=
  let j := if i < 3 then i else 0
  ⟨swIdx w.val j, by
    have hlt : ((List.range 3).all fun m =>
      (List.range 24).all fun u => swIdx u m < 24) = true := by decide +kernel
    rw [List.all_eq_true] at hlt
    have hj : j < 3 := by dsimp [j]; split_ifs with h <;> omega
    have hm := hlt j (List.mem_range.mpr hj)
    rw [List.all_eq_true] at hm
    exact of_decide_eq_true (hm w.val (List.mem_range.mpr w.isLt))⟩

/-- Coxeter inversion length `ℓ(w)` on `Fin 24` (`BringPermutohedron.perms`). -/
def invLenS4 (w : Fin 24) : ℕ :=
  let p := perms.getD w.val []
  ((List.range 4).flatMap fun a =>
    (List.range 4).filter fun b => a < b && p.getD b 0 < p.getD a 0).length

/-- Bruhat edge-orientation predicate `ℓ(w s_i) > ℓ(w)` on `Fin 24`. -/
def upPermS4 (i : ℕ) (w : Fin 24) : Bool :=
  decide (invLenS4 w < invLenS4 (sPermS4 i w))

/-- Right-regular Iwahori–Hecke generator `T_i` (`i ∈ {0, 1, 2}`) on `Fin 24 → R` over `[CommRing R]`. -/
def heckeOpS4 {R : Type*} [CommRing R] (h : R) (i : ℕ) : (Fin 24 → R) → (Fin 24 → R) :=
  graphHeckeOp (sPermS4 i) (upPermS4 i) h

/-- Canonical `24` reduced words in `{0, 1, 2}*` reaching each of the `24` elements of `S₄`. -/
def reducedWordsS4Table : List (List ℕ) :=
  [[], [2], [1], [1, 2], [2, 1], [1, 2, 1], [0], [0, 2], [0, 1], [0, 1, 2], [0, 2, 1], [0, 1, 2, 1],
   [1, 0], [1, 0, 2], [0, 1, 0], [0, 1, 0, 2], [1, 0, 2, 1], [0, 1, 0, 2, 1], [2, 1, 0], [1, 2, 1, 0],
   [0, 2, 1, 0], [0, 1, 2, 1, 0], [1, 0, 2, 1, 0], [0, 1, 0, 2, 1, 0]]

def reducedWordS4 (k : Fin 24) : List ℕ :=
  reducedWordsS4Table.getD k.val []

def heckeBasisOpS4 {R : Type*} [CommRing R] (h : R) (k : Fin 24) : (Fin 24 → R) → (Fin 24 → R) :=
  graphHeckeWord sPermS4 upPermS4 h (reducedWordS4 k)

/-- Explicit `{s₀, s₁}`-hexagon bottom vertex for `w : Fin 24` (`p[3] ∈ {3, 2, 1, 0}` selects
`[0, 1, 3, 9]`). -/
def hexBase01 (w : Fin 24) : Fin 24 :=
  let v3 := (perms.getD w.val []).getD 3 0
  if v3 == 3 then 0 else if v3 == 2 then 1 else if v3 == 1 then 3 else 9

/-- Explicit `{s₁, s₂}`-hexagon bottom vertex for `w : Fin 24` (`p[0] ∈ {0, 1, 2, 3}` selects
`[0, 6, 12, 18]`). -/
def hexBase12 (w : Fin 24) : Fin 24 :=
  let v0 := (perms.getD w.val []).getD 0 0
  if v0 == 0 then 0 else if v0 == 1 then 6 else if v0 == 2 then 12 else 18

/-- Executable boolean hexagon check (`0` existential search). -/
def isOnDirectedHexagonBool (si sj : Fin 24 → Fin 24) (upi upj : Fin 24 → Bool)
    (b w : Fin 24) : Bool :=
  let u1 := si b
  let v1 := sj b
  let u2 := sj u1
  let v2 := si v1
  let t := si u2
  (si u1 == b) && (sj v1 == b) &&
  (sj u2 == u1) && (si v2 == v1) &&
  (si t == u2) && (sj v2 == t) && (sj t == v2) &&
  upi b && upj b &&
  (!upi u1) && upj u1 &&
  upi v1 && (!upj v1) &&
  upi u2 && (!upj u2) &&
  (!upi v2) && upj v2 &&
  (!upi t) && (!upj t) &&
  ((w == b) || (w == u1) || (w == v1) || (w == u2) || (w == v2) || (w == t))

lemma isOnDirectedHexagonBool_sound (si sj : Fin 24 → Fin 24) (upi upj : Fin 24 → Bool)
    (b w : Fin 24) (h : isOnDirectedHexagonBool si sj upi upj b w = true) :
    IsOnDirectedHexagon si sj upi upj b w := by
  unfold isOnDirectedHexagonBool at h
  unfold IsOnDirectedHexagon
  simp only [Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true', beq_iff_eq] at h
  rcases h with ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩, h10⟩,
    h11⟩, h12⟩, h13⟩, h14⟩, h15⟩, h16⟩, h17⟩, h18⟩, h19⟩, h20⟩
  refine ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18,
    h19, ?_⟩
  rcases h20 with ((((h20 | h20) | h20) | h20) | h20) | h20
  · exact Or.inl h20
  · exact Or.inr (Or.inl h20)
  · exact Or.inr (Or.inr (Or.inl h20))
  · exact Or.inr (Or.inr (Or.inr (Or.inl h20)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h20))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h20))))

lemma sPermS4_inv (i : ℕ) (w : Fin 24) : sPermS4 i (sPermS4 i w) = w := by
  have hlt : ∀ m : Fin 3, ∀ u : Fin 24, sPermS4 m.val (sPermS4 m.val u) = u := by decide +kernel
  by_cases hi : i < 3
  · exact hlt ⟨i, hi⟩ w
  · have h0 : sPermS4 i = sPermS4 0 := by funext u; simp [sPermS4, hi]
    rw [h0]
    exact hlt ⟨0, by omega⟩ w

lemma upPermS4_flip (i : ℕ) (w : Fin 24) : upPermS4 i (sPermS4 i w) = !upPermS4 i w := by
  have hlt : ∀ m : Fin 3, ∀ u : Fin 24,
      upPermS4 m.val (sPermS4 m.val u) = !upPermS4 m.val u := by decide +kernel
  by_cases hi : i < 3
  · exact hlt ⟨i, hi⟩ w
  · have h0s : sPermS4 i = sPermS4 0 := by funext u; simp [sPermS4, hi]
    have h0u : upPermS4 i = upPermS4 0 := by funext u; simp [upPermS4, h0s]
    rw [h0s, h0u]
    exact hlt ⟨0, by omega⟩ w

lemma sPermS4_square_02 :
    (∀ w : Fin 24, sPermS4 0 (sPermS4 2 w) = sPermS4 2 (sPermS4 0 w)) ∧
    (∀ w : Fin 24, upPermS4 0 (sPermS4 2 w) = upPermS4 0 w) ∧
    (∀ w : Fin 24, upPermS4 2 (sPermS4 0 w) = upPermS4 2 w) := by
  decide +kernel

lemma sPermS4_hexagons_01_and_12 :
    (∀ w : Fin 24, ∃ b : Fin 24,
      IsOnDirectedHexagon (sPermS4 0) (sPermS4 1) (upPermS4 0) (upPermS4 1) b w) ∧
    (∀ w : Fin 24, ∃ b : Fin 24,
      IsOnDirectedHexagon (sPermS4 1) (sPermS4 2) (upPermS4 1) (upPermS4 2) b w) := by
  have h01 : ∀ w : Fin 24,
      isOnDirectedHexagonBool (sPermS4 0) (sPermS4 1) (upPermS4 0) (upPermS4 1) (hexBase01 w) w =
        true := by decide +kernel
  have h12 : ∀ w : Fin 24,
      isOnDirectedHexagonBool (sPermS4 1) (sPermS4 2) (upPermS4 1) (upPermS4 2) (hexBase12 w) w =
        true := by decide +kernel
  exact ⟨fun w => ⟨hexBase01 w, isOnDirectedHexagonBool_sound _ _ _ _ _ _ (h01 w)⟩,
    fun w => ⟨hexBase12 w, isOnDirectedHexagonBool_sound _ _ _ _ _ _ (h12 w)⟩⟩

lemma reducedWordS4_props :
    (∀ k : Fin 24, IsReducedWalk sPermS4 upPermS4 (0 : Fin 24) (reducedWordS4 k)) ∧
    (∀ k : Fin 24, walkEnd sPermS4 (0 : Fin 24) (reducedWordS4 k) = k) := by
  have hbool : ∀ k : Fin 24,
      isReducedWalkBool sPermS4 upPermS4 (0 : Fin 24) (reducedWordS4 k) = true := by
    decide +kernel
  exact ⟨fun k => isReducedWalkBool_sound sPermS4 upPermS4 (reducedWordS4 k) 0 (hbool k),
    by decide +kernel⟩

/-- **`H₄(R, h)` Regular Representation & `24`-Element Basis Theorem on the Bring Permutohedron
(`qou-t5wl`).** -/
theorem heckeS4_regular_rep_relations_and_basis_24
    {R : Type*} [CommRing R] (h : R) :
    (∀ i < 3, ∀ f : Fin 24 → R,
      heckeOpS4 h i (heckeOpS4 h i f) = fun w => h * heckeOpS4 h i f w + f w) ∧
    (∀ f : Fin 24 → R,
      heckeOpS4 h 0 (heckeOpS4 h 2 f) = heckeOpS4 h 2 (heckeOpS4 h 0 f)) ∧
    (∀ f : Fin 24 → R,
      heckeOpS4 h 0 (heckeOpS4 h 1 (heckeOpS4 h 0 f)) =
        heckeOpS4 h 1 (heckeOpS4 h 0 (heckeOpS4 h 1 f))) ∧
    (∀ f : Fin 24 → R,
      heckeOpS4 h 1 (heckeOpS4 h 2 (heckeOpS4 h 1 f)) =
        heckeOpS4 h 2 (heckeOpS4 h 1 (heckeOpS4 h 2 f))) ∧
    (∀ k : Fin 24, heckeBasisOpS4 h k (deltaFn (0 : Fin 24)) = deltaFn k) ∧
    (∀ c : Fin 24 → R,
      (∀ (f : Fin 24 → R) (w : Fin 24),
        (Finset.univ.sum fun k : Fin 24 => c k * heckeBasisOpS4 h k f w) = 0) →
      ∀ j : Fin 24, c j = 0) ∧
    (∀ (f : Fin 24 → R) (w : Fin 24),
      (Finset.univ.sum fun k : Fin 24 => f k * heckeBasisOpS4 h k (deltaFn (0 : Fin 24)) w) =
        f w) := by
  have hsq := sPermS4_square_02
  have hhex := sPermS4_hexagons_01_and_12
  have hred := reducedWordS4_props
  have hdelta : ∀ k : Fin 24, heckeBasisOpS4 h k (deltaFn (0 : Fin 24)) = deltaFn k := by
    intro k
    unfold heckeBasisOpS4
    rw [graphHeckeWord_delta_of_reduced sPermS4 upPermS4 h sPermS4_inv upPermS4_flip
      (reducedWordS4 k) 0 (hred.1 k), hred.2 k]
  refine ⟨?_, ?_, ?_, ?_, hdelta, ?_, ?_⟩
  · intro i _ f
    exact graphHeckeOp_quadratic (sPermS4 i) (upPermS4 i) h (sPermS4_inv i) (upPermS4_flip i) f
  · intro f
    exact graphHeckeOp_square_comm (sPermS4 0) (sPermS4 2) (upPermS4 0) (upPermS4 2) h
      hsq.1 hsq.2.1 hsq.2.2 f
  · intro f
    exact graphHeckeOp_hexagon_braid (sPermS4 0) (sPermS4 1) (upPermS4 0) (upPermS4 1) h hhex.1 f
  · intro f
    exact graphHeckeOp_hexagon_braid (sPermS4 1) (sPermS4 2) (upPermS4 1) (upPermS4 2) h hhex.2 f
  · intro c hrel
    have hinj :
        Function.Injective (fun k : Fin 24 => walkEnd sPermS4 (0 : Fin 24) (reducedWordS4 k)) := by
      intro a b hab
      dsimp only at hab
      rw [hred.2 a, hred.2 b] at hab
      exact hab
    exact graphHeckeWord_linear_independent sPermS4 upPermS4 h sPermS4_inv upPermS4_flip
      (0 : Fin 24) reducedWordS4 hred.1 hinj c hrel
  · intro f w
    have hcongr :
        ∀ k : Fin 24,
          f k * heckeBasisOpS4 h k (deltaFn (0 : Fin 24)) w = if k = w then f w else 0 := by
      intro k
      rw [hdelta k]
      unfold deltaFn
      by_cases hkw : k = w
      · subst hkw; simp
      · have hwk : w ≠ k := Ne.symm hkw
        simp [hkw, hwk]
    simp_rw [hcongr]
    simp

end GraphHeckeRegularBasis

end QOU.BringsSurface.BringPermutohedronTriangulationAndHeckeGraph

