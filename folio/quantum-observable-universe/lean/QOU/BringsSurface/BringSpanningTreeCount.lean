import MathlibExt.Electrical.SpanningTreeCount
import QOU.BringsSurface.BringElectricalNetwork
import QOU.BringsSurface.BringAmpereWire

/-!
# The spanning trees of the Bring map and of its dual

`Γ` is the vertex graph of the regular map `{5,4}` of Bring's surface (30 vertices, degree 4) and `Γ*`
the graph of the dual map (24 pentagons, degree 5). Both are simple graphs.

* `bring_spanningTrees`: `τ(Γ) = 2²⁵ 3⁴ 5³ 7⁴`;
* `bringDual_spanningTrees`: `τ(Γ*) = 2²⁵ 3⁴ 5⁷`;
* `spanningTrees_ratio`: `5⁴ τ(Γ) = 7⁴ τ(Γ*)`.

`τ(G)` is the number of trees `T ≤ G` on all the vertices. By Kirchhoff's theorem
(`MathlibExt.Electrical.det_redLap_graphNet`) it is the determinant of the reduced Laplacian. The
determinant is computed by elimination: `certV`, `certF` hold the columns of an upper triangular integer
matrix `P` for which `L P` is lower triangular (`RNetwork.det_redLap_mul_prod`). The identities between
integers are checked by `decide +kernel`. No spectrum and no empirical value enters.

-- Ref: [biggs1993] N. Biggs, Algebraic Graph Theory, 2nd ed. (1993), Ch. 6.
-/

set_option autoImplicit false

namespace QOU.Brings.SpanningTreeCount

open MathlibExt.Electrical Finset

/-- The vertex graph `Γ` of the Bring map. -/
def bringGraph : SimpleGraph (Fin 30) where
  Adj i j := Electrical.cZ i j ≠ 0
  symm := ⟨fun i j h => (Electrical.cZ_symm j i).trans_ne h⟩
  loopless := ⟨fun _ h => h (if_pos rfl)⟩

instance : DecidableRel bringGraph.Adj := fun i j => inferInstanceAs (Decidable (Electrical.cZ i j ≠ 0))

/-- The five neighbours of each pentagon. -/
def faceNbr : List (List ℕ) :=
  [[1, 2, 6, 9, 18],
   [0, 4, 7, 11, 12],
   [0, 3, 12, 15, 19],
   [2, 5, 6, 13, 17],
   [1, 5, 13, 18, 21],
   [3, 4, 7, 19, 23],
   [0, 3, 7, 8, 20],
   [1, 5, 6, 10, 14],
   [6, 9, 13, 14, 21],
   [0, 8, 11, 15, 16],
   [7, 11, 15, 19, 20],
   [1, 9, 10, 21, 22],
   [1, 2, 13, 14, 22],
   [3, 4, 8, 12, 16],
   [7, 8, 12, 15, 23],
   [2, 9, 10, 14, 17],
   [9, 13, 17, 18, 22],
   [3, 15, 16, 20, 23],
   [0, 4, 16, 19, 20],
   [2, 5, 10, 18, 22],
   [6, 10, 17, 18, 21],
   [4, 8, 11, 20, 23],
   [11, 12, 16, 19, 23],
   [5, 14, 17, 21, 22]]

/-- The number of edges that two pentagons share (`lap2_eq`). -/
def shared (i j : ℕ) : ℤ := if j ∈ faceNbr.getD i [] then 1 else 0

/-- `shared` is read off the face Laplacian of the Bring map: `Δ₂ = 5 − shared`. -/
theorem lap2_eq : AmpereWire.lap2 = (List.range 24).map fun i => (List.range 24).map fun j =>
    (if i = j then 5 else 0) - shared i j := by decide +kernel

theorem shared_symm : ∀ i j : Fin 24, shared i j = shared j i := by decide +kernel

theorem shared_self : ∀ i : Fin 24, shared i i = 0 := by decide +kernel

/-- The graph `Γ*` of the dual map: two pentagons are adjacent when they share an edge. -/
def bringDualGraph : SimpleGraph (Fin 24) where
  Adj i j := shared i j ≠ 0
  symm := ⟨fun i j h => (shared_symm j i).trans_ne h⟩
  loopless := ⟨fun i h => h (shared_self i)⟩

instance : DecidableRel bringDualGraph.Adj := fun i j => inferInstanceAs (Decidable (shared i j ≠ 0))

/-- No two vertices of the Bring map are joined by two edges. (`lap2_eq` says the same for the faces.) -/
theorem cZ_eq_zero_or_one : ∀ i j, Electrical.cZ i j = 0 ∨ Electrical.cZ i j = 1 := by decide +kernel

/-- Entry `(x, y)` of the matrix with the columns `c`. -/
def col (c : List (List ℤ)) (x y : ℕ) : ℤ := (c.getD y []).getD x 0

/-- The columns of `P` for `Γ`, up to the diagonal. -/
def certV : List (List ℤ) :=
  [[1],
   [0, 1],
   [0, 0, 1],
   [0, 0, 0, 1],
   [0, 0, 0, 0, 1],
   [0, 0, 0, 0, 0, 1],
   [1, 0, 0, 0, 0, 0, 4],
   [0, 1, 0, 0, 0, 0, 0, 4],
   [0, 0, 1, 0, 0, 0, 0, 0, 4],
   [0, 0, 0, 1, 0, 0, 0, 0, 0, 4],
   [0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 4],
   [0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 4],
   [1, 0, 0, 4, 0, 0, 4, 0, 0, 1, 0, 0, 15],
   [0, 1, 0, 0, 0, 4, 0, 4, 0, 0, 0, 1, 0, 15],
   [0, 0, 1, 0, 4, 0, 0, 0, 4, 0, 1, 0, 0, 0, 15],
   [7, 0, 0, 2, 0, 0, 2, 0, 0, 7, 0, 0, 1, 0, 0, 26],
   [0, 0, 7, 0, 2, 0, 0, 0, 2, 0, 7, 0, 0, 0, 1, 0, 26],
   [0, 7, 0, 0, 0, 2, 0, 2, 0, 0, 0, 7, 0, 1, 0, 0, 0, 26],
   [2, 26, 7, 7, 2, 1, 7, 7, 26, 2, 1, 2, 26, 2, 7, 1, 2, 7, 90],
   [16, 20, 9, 56, 204, 55, 9, 56, 20, 204, 55, 16, 20, 204, 56, 55, 16, 9, 15, 705],
   [332, 116, 112, 127, 392, 1216, 1216, 127, 392, 116, 112, 332, 392, 392, 1231, 112, 56, 112, 225,
    225, 4140],
   [5312, 6155, 18988, 2032, 1973, 2260, 2260, 19228, 6272, 6155, 1792, 1013, 1973, 6272, 2500, 18988,
    5195, 1792, 3600, 3600, 1755, 64485],
   [3752, 452, 1231, 226, 452, 1231, 1231, 418, 500, 452, 1039, 3704, 452, 500, 418, 1231, 3704, 1039,
    351, 351, 720, 720, 12546],
   [58, 163, 68, 488, 163, 68, 68, 68, 58, 163, 488, 163, 163, 58, 68, 68, 163, 488, 96, 96, 51, 51, 96,
    1626],
   [26, 11, 7, 7, 11, 10, 11, 11, 10, 7, 26, 7, 11, 26, 7, 10, 11, 7, 26, 11, 7, 7, 11, 10, 72],
   [556, 421, 1259, 569, 559, 596, 559, 421, 596, 569, 556, 1259, 1295, 740, 385, 412, 605, 523, 740,
    1295, 385, 523, 605, 412, 648, 3312],
   [139, 133, 176, 281, 112, 149, 149, 281, 112, 133, 176, 139, 185, 185, 124, 103, 290, 103, 148, 148,
    272, 140, 142, 140, 162, 162, 666],
   [37, 31, 38, 33, 54, 27, 56, 39, 25, 25, 39, 36, 40, 35, 29, 29, 35, 52, 33, 38, 37, 54, 27, 31, 36,
    38, 36, 110],
   [111, 139, 104, 109, 116, 81, 110, 115, 87, 133, 105, 110, 110, 105, 133, 87, 115, 110, 111, 116,
    109, 104, 139, 81, 108, 110, 112, 110, 220]]

/-- The diagonal of `L P` for `Γ`. -/
def diagV : List ℤ := [4, 4, 4, 4, 4, 4, 15, 15, 15, 15, 15, 15, 52, 52, 52, 90, 90, 90, 282, 2208,
    12897, 200736, 39024, 5040, 184, 8140, 1540, 224, 336]

/-- The columns of `P` for `Γ*`, up to the diagonal. -/
def certF : List (List ℤ) :=
  [[1],
   [1, 5],
   [5, 1, 24],
   [5, 1, 24, 115],
   [24, 115, 5, 1, 551],
   [2, 5, 5, 23, 23, 110],
   [115, 25, 46, 115, 10, 25, 504],
   [120, 275, 48, 120, 110, 275, 277, 1145],
   [275, 120, 110, 275, 48, 120, 1145, 277, 4898],
   [39175, 9515, 9000, 5825, 2472, 2845, 17280, 5928, 35472, 160080],
   [19715, 41311, 7639, 18480, 16475, 41064, 43697, 170365, 9925, 5928, 725753],
   [2695, 5938, 662, 615, 1375, 937, 1476, 2695, 1375, 5399, 5124, 22925],
   [12887, 28435, 25435, 7200, 6575, 4440, 6125, 8425, 2113, 4440, 3125, 7200, 107088],
   [1055703, 1590000, 1342820, 2952925, 2700775, 1319335, 1507930, 942975, 2588047, 837765, 297610,
    545075, 2705472, 10594540],
   [4260415, 6967896, 4057754, 4170830, 3446435, 4027785, 6532117, 12521660, 11707680, 3744308, 3055021,
    2753445, 11857525, 6236494, 42025481],
   [1233325, 1045373, 2088252, 854975, 462875, 525655, 917621, 1310425, 1189380, 2115379, 1892923,
    1010735, 1209505, 743347, 2170553, 7143455],
   [35909, 30475, 27660, 33241, 28123, 17135, 28405, 24311, 48564, 93005, 17135, 28123, 35909, 93005,
    28405, 33241, 319188],
   [16886, 14421, 24794, 45099, 10967, 14493, 19294, 16399, 18086, 25921, 14493, 10967, 16886, 25921,
    19294, 45099, 38567, 140993],
   [9762, 5722, 4278, 4208, 8739, 3321, 4278, 3658, 3762, 5722, 2001, 2689, 3762, 5842, 2968, 3658,
    8739, 3321, 28810],
   [8746716, 7113185, 13046172, 8300161, 7235910, 11483622, 6037572, 8229078, 4911905, 6470730,
    10976610, 4912105, 6442116, 6516822, 5534401, 8088906, 5694018, 4416617, 11065921, 33652961],
   [166980, 126115, 143460, 158455, 114906, 112750, 220860, 154986, 116827, 133210, 209550, 93775,
    99928, 124410, 105655, 156534, 131934, 190795, 211255, 135403, 507052],
   [2640, 2695, 2235, 2365, 3432, 2035, 2880, 2457, 3469, 2695, 2640, 3025, 1921, 2640, 2035, 2328,
    2013, 2035, 2695, 1921, 3469, 7095],
   [48, 49, 49, 43, 44, 37, 44, 43, 43, 49, 48, 55, 55, 48, 37, 44, 55, 37, 49, 55, 43, 37, 92]]

/-- The diagonal of `L P` for `Γ*`. -/
def diagF : List ℤ := [5, 24, 115, 551, 2640, 504, 2290, 4898, 23345, 725753, 3458400, 98164, 481570,
    42025481, 174040540, 27450168, 1409930, 576200, 116810, 121692480, 1702800, 22080, 240]

theorem certV_spec : ∀ x y : {x : Fin 30 // x ≠ 29}, x ≤ y →
    ∑ z, (graphNet ℤ bringGraph).redLap 29 x z * col certV z.1 y.1 =
      if x = y then diagV.getD x.1 0 else 0 := by decide +kernel

theorem certF_spec : ∀ x y : {x : Fin 24 // x ≠ 23}, x ≤ y →
    ∑ z, (graphNet ℤ bringDualGraph).redLap 23 x z * col certF z.1 y.1 =
      if x = y then diagF.getD x.1 0 else 0 := by decide +kernel

theorem det_bring : ((graphNet ℤ bringGraph).redLap 29).det = 2 ^ 25 * 3 ^ 4 * 5 ^ 3 * 7 ^ 4 := by
  have h := (graphNet ℤ bringGraph).det_redLap_mul_prod 29 (fun x y => col certV x y)
    (fun x => diagV.getD x 0) (by decide +kernel) certV_spec
  have hp : ∏ x : {x : Fin 30 // x ≠ 29}, col certV x.1 x.1 ≠ 0 := by decide +kernel
  refine mul_right_cancel₀ hp (h.trans ?_)
  decide +kernel

theorem det_bringDual : ((graphNet ℤ bringDualGraph).redLap 23).det = 2 ^ 25 * 3 ^ 4 * 5 ^ 7 := by
  have h := (graphNet ℤ bringDualGraph).det_redLap_mul_prod 23 (fun x y => col certF x y)
    (fun x => diagF.getD x 0) (by decide +kernel) certF_spec
  have hp : ∏ x : {x : Fin 24 // x ≠ 23}, col certF x.1 x.1 ≠ 0 := by decide +kernel
  refine mul_right_cancel₀ hp (h.trans ?_)
  decide +kernel

/-- **`τ(Γ) = 2²⁵ 3⁴ 5³ 7⁴`**: the number of spanning trees of the vertex graph of the Bring map. -/
theorem bring_spanningTrees [DecidablePred (SimpleGraph.IsTree (V := Fin 30))]
    [∀ T : SimpleGraph (Fin 30), Fintype T.edgeSet] :
    Nat.card {T : SimpleGraph (Fin 30) // T.IsTree ∧ T ≤ bringGraph} =
      2 ^ 25 * 3 ^ 4 * 5 ^ 3 * 7 ^ 4 := by
  have h := det_redLap_graphNet (R := ℤ) bringGraph 29
  rw [det_bring] at h
  exact_mod_cast h.symm

/-- **`τ(Γ*) = 2²⁵ 3⁴ 5⁷`**: the number of spanning trees of the graph of the dual map. -/
theorem bringDual_spanningTrees [DecidablePred (SimpleGraph.IsTree (V := Fin 24))]
    [∀ T : SimpleGraph (Fin 24), Fintype T.edgeSet] :
    Nat.card {T : SimpleGraph (Fin 24) // T.IsTree ∧ T ≤ bringDualGraph} =
      2 ^ 25 * 3 ^ 4 * 5 ^ 7 := by
  have h := det_redLap_graphNet (R := ℤ) bringDualGraph 23
  rw [det_bringDual] at h
  exact_mod_cast h.symm

/-- The two counts differ by the factor `(7/5)⁴`. -/
theorem spanningTrees_ratio [DecidablePred (SimpleGraph.IsTree (V := Fin 30))]
    [∀ T : SimpleGraph (Fin 30), Fintype T.edgeSet]
    [DecidablePred (SimpleGraph.IsTree (V := Fin 24))]
    [∀ T : SimpleGraph (Fin 24), Fintype T.edgeSet] :
    5 ^ 4 * Nat.card {T : SimpleGraph (Fin 30) // T.IsTree ∧ T ≤ bringGraph} =
      7 ^ 4 * Nat.card {T : SimpleGraph (Fin 24) // T.IsTree ∧ T ≤ bringDualGraph} := by
  rw [bring_spanningTrees, bringDual_spanningTrees]
  norm_num

/-- **Every item of the page.** `Γ` has `30` vertices of degree `4` and `60` edges; `Γ*` has `24`
vertices of degree `5`. The numbers of spanning trees are `2²⁵ 3⁴ 5³ 7⁴` and `2²⁵ 3⁴ 5⁷`, they are
the determinants of the reduced Laplacians, and `5⁴ τ(Γ) = 7⁴ τ(Γ*)`. -/
theorem spanning_trees_every_item [DecidablePred (SimpleGraph.IsTree (V := Fin 30))]
    [∀ T : SimpleGraph (Fin 30), Fintype T.edgeSet]
    [DecidablePred (SimpleGraph.IsTree (V := Fin 24))]
    [∀ T : SimpleGraph (Fin 24), Fintype T.edgeSet] :
    ((∀ i : Fin 30, (Finset.univ.filter fun j => bringGraph.Adj i j).card = 4) ∧
      (Finset.univ.filter fun p : Fin 30 × Fin 30 => p.1 < p.2 ∧ bringGraph.Adj p.1 p.2).card = 60) ∧
    ((∀ i j : Fin 24, bringDualGraph.Adj i j ↔ shared i j ≠ 0) ∧
      ∀ i : Fin 24, (Finset.univ.filter fun j => bringDualGraph.Adj i j).card = 5) ∧
    Nat.card {T : SimpleGraph (Fin 30) // T.IsTree ∧ T ≤ bringGraph} =
      2 ^ 25 * 3 ^ 4 * 5 ^ 3 * 7 ^ 4 ∧
    Nat.card {T : SimpleGraph (Fin 24) // T.IsTree ∧ T ≤ bringDualGraph} = 2 ^ 25 * 3 ^ 4 * 5 ^ 7 ∧
    5 ^ 4 * Nat.card {T : SimpleGraph (Fin 30) // T.IsTree ∧ T ≤ bringGraph} =
      7 ^ 4 * Nat.card {T : SimpleGraph (Fin 24) // T.IsTree ∧ T ≤ bringDualGraph} ∧
    ((graphNet ℤ bringGraph).redLap 29).det =
      Nat.card {T : SimpleGraph (Fin 30) // T.IsTree ∧ T ≤ bringGraph} ∧
    ((graphNet ℤ bringDualGraph).redLap 23).det =
      Nat.card {T : SimpleGraph (Fin 24) // T.IsTree ∧ T ≤ bringDualGraph} :=
  ⟨⟨by decide +kernel, by decide +kernel⟩, ⟨fun _ _ => Iff.rfl, by decide +kernel⟩,
    bring_spanningTrees, bringDual_spanningTrees, spanningTrees_ratio,
    by rw [det_bring, bring_spanningTrees]; norm_num,
    by rw [det_bringDual, bringDual_spanningTrees]; norm_num⟩

end QOU.Brings.SpanningTreeCount
