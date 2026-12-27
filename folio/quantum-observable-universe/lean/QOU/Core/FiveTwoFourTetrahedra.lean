import QOU.Core.IdealGluingCycles
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Group
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-!
# Four ideal tetrahedra for Riley's group of `5₂`

The algebra of an ideal triangulation of `ℍ³` modulo Riley's group of `5₂` by four tetrahedra. It arises from the triangulation
`ftGluing` by three tetrahedra by one 2–3 move: the tetrahedra 1, 2, 3 here share the edge from `∞` to
`−8u² + 4u − 14`, and together they are a bipyramid over a triangle.

* `ffGluing`: the face pairing and its edge cycles, of lengths 6, 7, 8 and 3.
* `edge_equations`: around every edge the product of the shape parameters is `1` if and only if
  `w (1 − z)² (1 − w) = 1` and `(1 − z) w² = −z`, over every commutative ring.
* `ffWord`, `ffWord_hol`: the face pairings are words in two letters, and every edge cycle closes in a group in
  which Riley's relation for `5₂` holds; `closure_ffWord`: they generate the whole group.
* `ffFace`, `ffCusp`: at a root `u` of Riley's polynomial `u³ − u² + 2u − 1`, over every commutative ring, the
  words carry the ideal vertices to each other, with scalars that are the ratios of a potential on the cusps.

The geometric half is `QOU.Transcendental.MassTheory.FiveTwoFourTetrahedra`.
-/

set_option autoImplicit false
set_option linter.style.longLine false
set_option linter.unusedSimpArgs false

namespace QOU.Core.FiveTwoFourTetrahedra

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles

/-! ## The gluing -/


/-- The face pairing of the four tetrahedra. -/
def ffGluing : Gluing 4 where
  partner := ![![(1, 0), (3, 3), (3, 0), (2, 1)], ![(0, 0), (2, 0), (2, 3), (3, 1)], ![(1, 1), (0, 3), (3, 2), (1, 2)], ![(0, 2), (1, 3), (2, 2), (0, 1)]]
  perm := ![![![0, 2, 1, 3], ![0, 3, 2, 1], ![3, 2, 0, 1], ![3, 2, 0, 1]], ![![0, 2, 1, 3], ![3, 0, 1, 2], ![0, 1, 3, 2], ![0, 3, 2, 1]], ![![1, 2, 3, 0], ![2, 3, 1, 0], ![0, 3, 2, 1], ![0, 1, 3, 2]], ![![2, 3, 1, 0], ![0, 3, 2, 1], ![0, 3, 2, 1], ![0, 3, 2, 1]]]

theorem ffGluing_wellFormed : ffGluing.WellFormed := by decide

/-- One flag from each edge cycle. -/
def ffReps : Fin 8 → Flag 4 := ![(0, 0, 1), (0, 0, 2), (0, 0, 3), (0, 1, 2), (0, 2, 1), (0, 2, 3), (1, 2, 3), (1, 3, 2)]
/-- The length of each edge cycle. -/
def ffPeriod : Fin 8 → ℕ := ![6, 6, 7, 8, 8, 7, 3, 3]
theorem ffGluing_cover : ∀ φ : Flag 4, φ.2.1 ≠ φ.2.2 →
    ∃ r : Fin 8, ∃ m : Fin 8, ffGluing.next^[m] (ffReps r) = φ := by decide
theorem ffGluing_period : ∀ r : Fin 8, ffGluing.next^[ffPeriod r] (ffReps r) = ffReps r := by decide
theorem ffGluing_minimal : ∀ r : Fin 8, ∀ m : Fin 8, 0 < (m : ℕ) → (m : ℕ) < ffPeriod r →
    ffGluing.next^[m] (ffReps r) ≠ ffReps r := by decide

theorem ffGluing_keys_0 : (List.range 6).map (fun m => edgeKey (ffGluing.next^[m] (ffReps 0))) =
    [(0, 0), (1, 1), (2, 2), (1, 0), (0, 1), (3, 2)] := by decide
theorem ffGluing_exits_0 : (List.range 6).map (fun m => exitFace (ffGluing.next^[m] (ffReps 0))) =
    [(0, 0), (1, 2), (2, 0), (1, 0), (0, 2), (3, 3)] := by decide
theorem ffGluing_keys_1 : (List.range 6).map (fun m => edgeKey (ffGluing.next^[m] (ffReps 1))) =
    [(0, 1), (1, 0), (2, 2), (1, 1), (0, 0), (3, 2)] := by decide
theorem ffGluing_exits_1 : (List.range 6).map (fun m => exitFace (ffGluing.next^[m] (ffReps 1))) =
    [(0, 0), (1, 1), (2, 3), (1, 0), (0, 1), (3, 0)] := by decide
theorem ffGluing_keys_2 : (List.range 7).map (fun m => edgeKey (ffGluing.next^[m] (ffReps 2))) =
    [(0, 2), (1, 2), (3, 0), (0, 0), (2, 0), (1, 2), (2, 1)] := by decide
theorem ffGluing_exits_2 : (List.range 7).map (fun m => exitFace (ffGluing.next^[m] (ffReps 2))) =
    [(0, 0), (1, 3), (3, 0), (0, 3), (2, 0), (1, 2), (2, 1)] := by decide
theorem ffGluing_keys_3 : (List.range 8).map (fun m => edgeKey (ffGluing.next^[m] (ffReps 3))) =
    [(0, 2), (3, 0), (2, 2), (0, 1), (3, 1), (1, 1), (2, 1), (3, 1)] := by decide
theorem ffGluing_exits_3 : (List.range 8).map (fun m => exitFace (ffGluing.next^[m] (ffReps 3))) =
    [(0, 1), (3, 2), (2, 1), (0, 1), (3, 1), (1, 1), (2, 2), (3, 0)] := by decide
theorem ffGluing_keys_4 : (List.range 8).map (fun m => edgeKey (ffGluing.next^[m] (ffReps 4))) =
    [(0, 2), (3, 1), (2, 1), (1, 1), (3, 1), (0, 1), (2, 2), (3, 0)] := by decide
theorem ffGluing_exits_4 : (List.range 8).map (fun m => exitFace (ffGluing.next^[m] (ffReps 4))) =
    [(0, 2), (3, 2), (2, 0), (1, 3), (3, 3), (0, 3), (2, 2), (3, 3)] := by decide
theorem ffGluing_keys_5 : (List.range 7).map (fun m => edgeKey (ffGluing.next^[m] (ffReps 5))) =
    [(0, 0), (3, 0), (1, 2), (0, 2), (2, 1), (1, 2), (2, 0)] := by decide
theorem ffGluing_exits_5 : (List.range 7).map (fun m => exitFace (ffGluing.next^[m] (ffReps 5))) =
    [(0, 2), (3, 1), (1, 0), (0, 3), (2, 3), (1, 1), (2, 1)] := by decide
theorem ffGluing_keys_6 : (List.range 3).map (fun m => edgeKey (ffGluing.next^[m] (ffReps 6))) =
    [(1, 0), (2, 0), (3, 2)] := by decide
theorem ffGluing_exits_6 : (List.range 3).map (fun m => exitFace (ffGluing.next^[m] (ffReps 6))) =
    [(1, 2), (2, 2), (3, 1)] := by decide
theorem ffGluing_keys_7 : (List.range 3).map (fun m => edgeKey (ffGluing.next^[m] (ffReps 7))) =
    [(1, 0), (3, 2), (2, 0)] := by decide
theorem ffGluing_exits_7 : (List.range 3).map (fun m => exitFace (ffGluing.next^[m] (ffReps 7))) =
    [(1, 3), (3, 2), (2, 3)] := by decide

/-! ## The face pairings as words -/

/-- The letters `x, x⁻¹, y, y⁻¹`. -/
inductive Letter
  | x | xi | y | yi

section Words
variable {H K : Type*} [Group H] [Group K]

/-- The value of a letter. -/
def letterVal (x y : H) : Letter → H
  | .x => x
  | .xi => x⁻¹
  | .y => y
  | .yi => y⁻¹

/-- The value of a word. -/
def wordVal (x y : H) (w : List Letter) : H := (w.map (letterVal x y)).prod

theorem wordVal_hom (φ : H →* K) (x y : H) (w : List Letter) :
    φ (wordVal x y w) = wordVal (φ x) (φ y) w := by
  rw [wordVal, map_list_prod, List.map_map, wordVal]
  congr 2
  funext l
  cases l <;> simp [letterVal]

/-- Riley's matrices `x = (1 1; 0 1)` and `y = (1 0; −u 1)`, acting on pairs. -/
def letterAct {R : Type*} [CommRing R] (u : R) : Letter → R × R → R × R
  | .x, v => (v.1 + v.2, v.2)
  | .xi, v => (v.1 - v.2, v.2)
  | .y, v => (v.1, v.2 - u * v.1)
  | .yi, v => (v.1, v.2 + u * v.1)

/-- The action of a word. -/
def wordAct {R : Type*} [CommRing R] (u : R) (w : List Letter) (v : R × R) : R × R :=
  w.foldr (letterAct u) v


/-- The face pairings as words in the two generators. -/
def ffWord : Fin 4 → Fin 4 → List Letter :=
  ![![[.y, .x, .x, .y, .xi, .yi], [], [.y, .x, .yi, .x, .y, .xi, .yi], [.y, .x, .yi, .xi]], ![[.y, .x, .yi, .xi, .xi, .yi], [.y, .x, .yi], [], []], ![[.y, .xi, .yi], [.x, .y, .xi, .yi], [], []], ![[.y, .x, .yi, .xi, .y, .xi, .yi], [], [], []]]

/-- **Paired faces carry inverse words.** -/
theorem ffWord_partner (x y : H) (i k : Fin 4) :
    wordVal x y (ffWord (ffGluing.partner i k).1 (ffGluing.partner i k).2) =
      (wordVal x y (ffWord i k))⁻¹ := by
  fin_cases i <;> fin_cases k <;>
    simp [ffWord, ffGluing, wordVal, letterVal, mul_assoc]

/-- **Every edge cycle closes** in a group in which Riley's relation for `5₂` holds. -/
theorem ffWord_hol {x y : H}
    (hr : (x * y * x⁻¹ * y⁻¹ * x * y) * x * (x * y * x⁻¹ * y⁻¹ * x * y)⁻¹ * y⁻¹ = 1) (r : Fin 8) :
    cycleHol ffGluing (fun f => wordVal x y (ffWord f.1 f.2)) (ffReps r) (ffPeriod r) = 1 := by
  fin_cases r
  · change cycleHol ffGluing (fun f => wordVal x y (ffWord f.1 f.2)) (ffReps 0) (ffPeriod 0) = 1
    rw [cycleHol_eq, show ffPeriod 0 = 6 from rfl, ffGluing_exits_0]
    change (wordVal x y [.y, .x, .x, .y, .xi, .yi])⁻¹ * ((wordVal x y [])⁻¹ * ((wordVal x y [.y, .xi, .yi])⁻¹ * ((wordVal x y [.y, .x, .yi, .xi, .xi, .yi])⁻¹ * ((wordVal x y [.y, .x, .yi, .x, .y, .xi, .yi])⁻¹ * ((wordVal x y [])⁻¹ * 1))))) = 1
    simp only [wordVal, letterVal, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil]
    group
  · change cycleHol ffGluing (fun f => wordVal x y (ffWord f.1 f.2)) (ffReps 1) (ffPeriod 1) = 1
    rw [cycleHol_eq, show ffPeriod 1 = 6 from rfl, ffGluing_exits_1]
    change (wordVal x y [.y, .x, .x, .y, .xi, .yi])⁻¹ * ((wordVal x y [.y, .x, .yi])⁻¹ * ((wordVal x y [])⁻¹ * ((wordVal x y [.y, .x, .yi, .xi, .xi, .yi])⁻¹ * ((wordVal x y [])⁻¹ * ((wordVal x y [.y, .x, .yi, .xi, .y, .xi, .yi])⁻¹ * 1))))) = 1
    simp only [wordVal, letterVal, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil]
    group
  · change cycleHol ffGluing (fun f => wordVal x y (ffWord f.1 f.2)) (ffReps 2) (ffPeriod 2) = 1
    rw [cycleHol_eq, show ffPeriod 2 = 7 from rfl, ffGluing_exits_2]
    change (wordVal x y [.y, .x, .x, .y, .xi, .yi])⁻¹ * ((wordVal x y [])⁻¹ * ((wordVal x y [.y, .x, .yi, .xi, .y, .xi, .yi])⁻¹ * ((wordVal x y [.y, .x, .yi, .xi])⁻¹ * ((wordVal x y [.y, .xi, .yi])⁻¹ * ((wordVal x y [])⁻¹ * ((wordVal x y [.x, .y, .xi, .yi])⁻¹ * 1)))))) = 1
    simp only [wordVal, letterVal, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil]
    calc _ = (x * y * x⁻¹ * y⁻¹ * x⁻¹ * y * x * y⁻¹ * x⁻¹) * ((x * y * x⁻¹ * y⁻¹ * x * y) * x * (x * y * x⁻¹ * y⁻¹ * x * y)⁻¹ * y⁻¹) * (x * y * x⁻¹ * y⁻¹ * x⁻¹ * y * x * y⁻¹ * x⁻¹)⁻¹ := by group
      _ = 1 := by rw [hr]; group
  · change cycleHol ffGluing (fun f => wordVal x y (ffWord f.1 f.2)) (ffReps 3) (ffPeriod 3) = 1
    rw [cycleHol_eq, show ffPeriod 3 = 8 from rfl, ffGluing_exits_3]
    change (wordVal x y [])⁻¹ * ((wordVal x y [])⁻¹ * ((wordVal x y [.x, .y, .xi, .yi])⁻¹ * ((wordVal x y [])⁻¹ * ((wordVal x y [])⁻¹ * ((wordVal x y [.y, .x, .yi])⁻¹ * ((wordVal x y [])⁻¹ * ((wordVal x y [.y, .x, .yi, .xi, .y, .xi, .yi])⁻¹ * 1))))))) = 1
    simp only [wordVal, letterVal, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil]
    group
  · change cycleHol ffGluing (fun f => wordVal x y (ffWord f.1 f.2)) (ffReps 4) (ffPeriod 4) = 1
    rw [cycleHol_eq, show ffPeriod 4 = 8 from rfl, ffGluing_exits_4]
    change (wordVal x y [.y, .x, .yi, .x, .y, .xi, .yi])⁻¹ * ((wordVal x y [])⁻¹ * ((wordVal x y [.y, .xi, .yi])⁻¹ * ((wordVal x y [])⁻¹ * ((wordVal x y [])⁻¹ * ((wordVal x y [.y, .x, .yi, .xi])⁻¹ * ((wordVal x y [])⁻¹ * ((wordVal x y [])⁻¹ * 1))))))) = 1
    simp only [wordVal, letterVal, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil]
    group
  · change cycleHol ffGluing (fun f => wordVal x y (ffWord f.1 f.2)) (ffReps 5) (ffPeriod 5) = 1
    rw [cycleHol_eq, show ffPeriod 5 = 7 from rfl, ffGluing_exits_5]
    change (wordVal x y [.y, .x, .yi, .x, .y, .xi, .yi])⁻¹ * ((wordVal x y [])⁻¹ * ((wordVal x y [.y, .x, .yi, .xi, .xi, .yi])⁻¹ * ((wordVal x y [.y, .x, .yi, .xi])⁻¹ * ((wordVal x y [])⁻¹ * ((wordVal x y [.y, .x, .yi])⁻¹ * ((wordVal x y [.x, .y, .xi, .yi])⁻¹ * 1)))))) = 1
    simp only [wordVal, letterVal, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil]
    calc _ = (x * y * x * y⁻¹ * x⁻¹ * y * x * y⁻¹ * x⁻¹ * y⁻¹) * ((x * y * x⁻¹ * y⁻¹ * x * y) * x * (x * y * x⁻¹ * y⁻¹ * x * y)⁻¹ * y⁻¹)⁻¹ * (x * y * x * y⁻¹ * x⁻¹ * y * x * y⁻¹ * x⁻¹ * y⁻¹)⁻¹ := by group
      _ = 1 := by rw [hr]; group
  · change cycleHol ffGluing (fun f => wordVal x y (ffWord f.1 f.2)) (ffReps 6) (ffPeriod 6) = 1
    rw [cycleHol_eq, show ffPeriod 6 = 3 from rfl, ffGluing_exits_6]
    change (wordVal x y [])⁻¹ * ((wordVal x y [])⁻¹ * ((wordVal x y [])⁻¹ * 1)) = 1
    simp only [wordVal, letterVal, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil]
    group
  · change cycleHol ffGluing (fun f => wordVal x y (ffWord f.1 f.2)) (ffReps 7) (ffPeriod 7) = 1
    rw [cycleHol_eq, show ffPeriod 7 = 3 from rfl, ffGluing_exits_7]
    change (wordVal x y [])⁻¹ * ((wordVal x y [])⁻¹ * ((wordVal x y [])⁻¹ * 1)) = 1
    simp only [wordVal, letterVal, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil]
    group

end Words

section Ring
variable {R : Type*} [CommRing R]

/-- The ideal vertices in homogeneous coordinates: `(1, 0)` is `∞`, `(z, 1)` is `z`. -/
def ffV (u : R) : Fin 4 → Fin 4 → R × R :=
  ![![(1, 0), (-u^2 + u - 1, 1), (u^2 + 2, 1), (-3*u^2 + 2*u - 5, 1)], ![(1, 0), (-8*u^2 + 4*u - 14, 1), (u^2 + 2, 1), (-u^2 + u - 2, 1)], ![(1, 0), (-8*u^2 + 4*u - 14, 1), (-u^2 + u - 2, 1), (-3*u^2 + 2*u - 5, 1)], ![(1, 0), (-3*u^2 + 2*u - 5, 1), (u^2 + 2, 1), (-8*u^2 + 4*u - 14, 1)]]

/-- The scalar by which a pairing carries one vertex vector to the other. -/
def ffScal (u : R) : Fin 4 → Fin 4 → Fin 4 → R :=
  ![![![0, u, -u^2, u^2 - u + 2], ![1, 0, 1, 1], ![u^2 + u - 1, u, 0, 1], ![-u^2, 1, 2*u^2 - u + 3, 0]],
    ![![0, -2*u^2 + u - 3, u^2 - u + 2, u], ![-u^2, 0, -u^2, 1], ![1, 1, 0, 1], ![1, 1, 1, 0]],
    ![![0, -2*u^2 + u - 3, 1, -2*u^2 + u - 3], ![u^2, 0, 1, -2*u^2 + u - 3], ![1, 1, 0, 1], ![1, 1, 1, 0]],
    ![![0, 1, u^2 - u + 2, -5*u^2 + 2*u - 9], ![1, 0, 1, 1], ![1, 1, 0, 1], ![1, 1, 1, 0]]]

/-- The exponents of the cusp potential. -/
def ffExp : Fin 4 → Fin 4 → ℕ := ![![0, 2, 4, 4], ![0, 8, 4, 2], ![0, 8, 2, 4], ![0, 4, 4, 8]]

/-- **The cusp potential**, a power of the inverse `u² − u + 2` of `u`. -/
def ffPsi (u : R) (i m : Fin 4) : R := (u ^ 2 - u + 2) ^ ffExp i m

private theorem face_0_0_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .x, .x, .y, .xi, .yi] (-u^2 + u - 1, 1) = ((u) * (u^2 + 2), (u) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (-2*u) * hu
  · linear_combination (2*u^2 - 2*u - 1) * hu
private theorem face_0_0_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .x, .x, .y, .xi, .yi] (u^2 + 2, 1) = ((-u^2) * (-8*u^2 + 4*u - 14), (-u^2) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (-6*u - 3) * hu
  · linear_combination (-2*u^2 - 1) * hu
private theorem face_0_0_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .x, .x, .y, .xi, .yi] (-3*u^2 + 2*u - 5, 1) = ((u^2 - u + 2) * (-u^2 + u - 2), (u^2 - u + 2) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (-5*u) * hu
  · linear_combination (6*u^2 - 4*u + 1) * hu
private theorem face_0_1_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] ((1 : R), (0 : R)) = ((1) * (1 : R), (1) * 0) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_0_1_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] (u^2 + 2, 1) = ((1) * (u^2 + 2), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_0_1_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] (-3*u^2 + 2*u - 5, 1) = ((1) * (-3*u^2 + 2*u - 5), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_0_2_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .x, .yi, .x, .y, .xi, .yi] ((1 : R), (0 : R)) = ((u^2 + u - 1) * (-8*u^2 + 4*u - 14), (u^2 + u - 1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (8*u + 13) * hu
  · linear_combination (-u - 1) * hu
private theorem face_0_2_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .x, .yi, .x, .y, .xi, .yi] (-u^2 + u - 1, 1) = ((u) * (u^2 + 2), (u) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (-u^2 - u) * hu
  · linear_combination (u^3 - u - 1) * hu
private theorem face_0_2_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .x, .yi, .x, .y, .xi, .yi] (-3*u^2 + 2*u - 5, 1) = ((1) * (-3*u^2 + 2*u - 5), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (-3*u^2 - 4*u - 1) * hu
  · linear_combination (3*u^3 + u^2) * hu
private theorem face_0_3_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .x, .yi, .xi] ((1 : R), (0 : R)) = ((-u^2) * (-3*u^2 + 2*u - 5), (-u^2) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (-3*u - 1) * hu
  · linear_combination (0) * hu
private theorem face_0_3_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .x, .yi, .xi] (-u^2 + u - 1, 1) = ((1) * (-u^2 + u - 2), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (-1) * hu
  · linear_combination (u) * hu
private theorem face_0_3_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .x, .yi, .xi] (u^2 + 2, 1) = ((2*u^2 - u + 3) * (1 : R), (2*u^2 - u + 3) * 0) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (1) * hu
  · linear_combination (-u - 1) * hu
private theorem face_1_0_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .x, .yi, .xi, .xi, .yi] (-8*u^2 + 4*u - 14, 1) = ((-2*u^2 + u - 3) * (u^2 + 2), (-2*u^2 + u - 3) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (18*u + 9) * hu
  · linear_combination (-16*u^2 + 8*u - 4) * hu
private theorem face_1_0_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .x, .yi, .xi, .xi, .yi] (u^2 + 2, 1) = ((u^2 - u + 2) * (-u^2 + u - 1), (u^2 - u + 2) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (-u - 3) * hu
  · linear_combination (2*u^2 + 1) * hu
private theorem face_1_0_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .x, .yi, .xi, .xi, .yi] (-u^2 + u - 2, 1) = ((u) * (-3*u^2 + 2*u - 5), (u) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (2*u + 3) * hu
  · linear_combination (-2*u^2 + 2*u - 1) * hu
private theorem face_1_1_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .x, .yi] ((1 : R), (0 : R)) = ((-u^2) * (-3*u^2 + 2*u - 5), (-u^2) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (-3*u - 1) * hu
  · linear_combination (0) * hu
private theorem face_1_1_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .x, .yi] (u^2 + 2, 1) = ((-u^2) * (-8*u^2 + 4*u - 14), (-u^2) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (-8*u - 3) * hu
  · linear_combination (-u - 1) * hu
private theorem face_1_1_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .x, .yi] (-u^2 + u - 2, 1) = ((1) * (-u^2 + u - 2), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (-1) * hu
  · linear_combination (u) * hu
private theorem face_1_2_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] ((1 : R), (0 : R)) = ((1) * (1 : R), (1) * 0) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_1_2_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] (-8*u^2 + 4*u - 14, 1) = ((1) * (-8*u^2 + 4*u - 14), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_1_2_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] (-u^2 + u - 2, 1) = ((1) * (-u^2 + u - 2), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_1_3_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] ((1 : R), (0 : R)) = ((1) * (1 : R), (1) * 0) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_1_3_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] (-8*u^2 + 4*u - 14, 1) = ((1) * (-8*u^2 + 4*u - 14), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_1_3_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] (u^2 + 2, 1) = ((1) * (u^2 + 2), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_2_0_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .xi, .yi] (-8*u^2 + 4*u - 14, 1) = ((-2*u^2 + u - 3) * (u^2 + 2), (-2*u^2 + u - 3) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (2*u + 9) * hu
  · linear_combination (-8*u - 4) * hu
private theorem face_2_0_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .xi, .yi] (-u^2 + u - 2, 1) = ((1) * (-u^2 + u - 2), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (1) * hu
  · linear_combination (-u) * hu
private theorem face_2_0_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .xi, .yi] (-3*u^2 + 2*u - 5, 1) = ((-2*u^2 + u - 3) * (1 : R), (-2*u^2 + u - 3) * 0) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (3) * hu
  · linear_combination (-3*u - 1) * hu
private theorem face_2_1_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.x, .y, .xi, .yi] ((1 : R), (0 : R)) = ((u^2) * (u^2 + 2), (u^2) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (-u - 1) * hu
  · linear_combination (0) * hu
private theorem face_2_1_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.x, .y, .xi, .yi] (-u^2 + u - 2, 1) = ((1) * (-u^2 + u - 1), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (1 - u) * hu
  · linear_combination (-u) * hu
private theorem face_2_1_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.x, .y, .xi, .yi] (-3*u^2 + 2*u - 5, 1) = ((-2*u^2 + u - 3) * (1 : R), (-2*u^2 + u - 3) * 0) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (2 - 3*u) * hu
  · linear_combination (-3*u - 1) * hu
private theorem face_2_2_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] ((1 : R), (0 : R)) = ((1) * (1 : R), (1) * 0) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_2_2_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] (-8*u^2 + 4*u - 14, 1) = ((1) * (-8*u^2 + 4*u - 14), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_2_2_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] (-3*u^2 + 2*u - 5, 1) = ((1) * (-3*u^2 + 2*u - 5), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_2_3_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] ((1 : R), (0 : R)) = ((1) * (1 : R), (1) * 0) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_2_3_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] (-8*u^2 + 4*u - 14, 1) = ((1) * (-8*u^2 + 4*u - 14), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_2_3_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] (-u^2 + u - 2, 1) = ((1) * (-u^2 + u - 2), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_3_0_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .x, .yi, .xi, .y, .xi, .yi] (-3*u^2 + 2*u - 5, 1) = ((1) * (-3*u^2 + 2*u - 5), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (3*u^2 + 4*u + 1) * hu
  · linear_combination (-3*u^3 - u^2) * hu
private theorem face_3_0_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .x, .yi, .xi, .y, .xi, .yi] (u^2 + 2, 1) = ((u^2 - u + 2) * (-u^2 + u - 1), (u^2 - u + 2) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (-u^2 - u - 3) * hu
  · linear_combination (u^3 + u^2 + u + 1) * hu
private theorem face_3_0_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [.y, .x, .yi, .xi, .y, .xi, .yi] (-8*u^2 + 4*u - 14, 1) = ((-5*u^2 + 2*u - 9) * (1 : R), (-5*u^2 + 2*u - 9) * 0) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (8*u^2 + 12*u + 6) * hu
  · linear_combination (-8*u^3 - 4*u^2 - 2*u - 1) * hu
private theorem face_3_1_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] ((1 : R), (0 : R)) = ((1) * (1 : R), (1) * 0) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_3_1_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] (u^2 + 2, 1) = ((1) * (u^2 + 2), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_3_1_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] (-8*u^2 + 4*u - 14, 1) = ((1) * (-8*u^2 + 4*u - 14), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_3_2_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] ((1 : R), (0 : R)) = ((1) * (1 : R), (1) * 0) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_3_2_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] (-3*u^2 + 2*u - 5, 1) = ((1) * (-3*u^2 + 2*u - 5), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_3_2_3 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] (-8*u^2 + 4*u - 14, 1) = ((1) * (-8*u^2 + 4*u - 14), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_3_3_0 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] ((1 : R), (0 : R)) = ((1) * (1 : R), (1) * 0) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_3_3_1 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] (-3*u^2 + 2*u - 5, 1) = ((1) * (-3*u^2 + 2*u - 5), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu
private theorem face_3_3_2 {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    wordAct u [] (u^2 + 2, 1) = ((1) * (u^2 + 2), (1) * 1) := by
  refine Prod.ext ?_ ?_ <;> simp only [wordAct, List.foldr, letterAct]
  · linear_combination (0) * hu
  · linear_combination (0) * hu

/-- **Each pairing sends the vertices of its face to the vertices of the partner face.** -/
theorem ffFace {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) (i k m : Fin 4) (hm : m ≠ k) :
    wordAct u (ffWord i k) (ffV u i m) =
      (ffScal u i k m * (ffV u (ffGluing.partner i k).1 (ffGluing.perm i k m)).1,
        ffScal u i k m * (ffV u (ffGluing.partner i k).1 (ffGluing.perm i k m)).2) := by
  fin_cases i <;> fin_cases k <;> fin_cases m <;> first | exact absurd rfl hm | skip
  · exact face_0_0_1 hu
  · exact face_0_0_2 hu
  · exact face_0_0_3 hu
  · exact face_0_1_0 hu
  · exact face_0_1_2 hu
  · exact face_0_1_3 hu
  · exact face_0_2_0 hu
  · exact face_0_2_1 hu
  · exact face_0_2_3 hu
  · exact face_0_3_0 hu
  · exact face_0_3_1 hu
  · exact face_0_3_2 hu
  · exact face_1_0_1 hu
  · exact face_1_0_2 hu
  · exact face_1_0_3 hu
  · exact face_1_1_0 hu
  · exact face_1_1_2 hu
  · exact face_1_1_3 hu
  · exact face_1_2_0 hu
  · exact face_1_2_1 hu
  · exact face_1_2_3 hu
  · exact face_1_3_0 hu
  · exact face_1_3_1 hu
  · exact face_1_3_2 hu
  · exact face_2_0_1 hu
  · exact face_2_0_2 hu
  · exact face_2_0_3 hu
  · exact face_2_1_0 hu
  · exact face_2_1_2 hu
  · exact face_2_1_3 hu
  · exact face_2_2_0 hu
  · exact face_2_2_1 hu
  · exact face_2_2_3 hu
  · exact face_2_3_0 hu
  · exact face_2_3_1 hu
  · exact face_2_3_2 hu
  · exact face_3_0_1 hu
  · exact face_3_0_2 hu
  · exact face_3_0_3 hu
  · exact face_3_1_0 hu
  · exact face_3_1_2 hu
  · exact face_3_1_3 hu
  · exact face_3_2_0 hu
  · exact face_3_2_1 hu
  · exact face_3_2_3 hu
  · exact face_3_3_0 hu
  · exact face_3_3_1 hu
  · exact face_3_3_2 hu

/-- **The cusp condition**: `c² ψ(target) = ψ(source)`. -/
theorem ffCusp {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) (i k m : Fin 4) (hm : m ≠ k) :
    ffScal u i k m ^ 2 * ffPsi u (ffGluing.partner i k).1 (ffGluing.perm i k m) = ffPsi u i m := by
  fin_cases i <;> fin_cases k <;> fin_cases m <;> first | exact absurd rfl hm | skip
  · change (u) ^ 2 * (u ^ 2 - u + 2) ^ 4 = (u ^ 2 - u + 2) ^ 2
    linear_combination (u^7 - 3*u^6 + 9*u^5 - 12*u^4 + 16*u^3 - 7*u^2 + 4*u + 4) * hu
  · change (-u^2) ^ 2 * (u ^ 2 - u + 2) ^ 8 = (u ^ 2 - u + 2) ^ 4
    linear_combination (u^17 - 7*u^16 + 35*u^15 - 118*u^14 + 323*u^13 - 694*u^12 + 1258*u^11 - 1855*u^10 + 2328*u^9 - 2352*u^8 + 2001*u^7 - 1271*u^6 + 662*u^5 - 167*u^4 + 40*u^3 + 40*u^2 + 16) * hu
  · change (u^2 - u + 2) ^ 2 * (u ^ 2 - u + 2) ^ 2 = (u ^ 2 - u + 2) ^ 4
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 0 = (u ^ 2 - u + 2) ^ 0
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 4 = (u ^ 2 - u + 2) ^ 4
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 4 = (u ^ 2 - u + 2) ^ 4
    linear_combination (0) * hu
  · change (u^2 + u - 1) ^ 2 * (u ^ 2 - u + 2) ^ 8 = (u ^ 2 - u + 2) ^ 0
    linear_combination (u^17 - 5*u^16 + 20*u^15 - 43*u^14 + 67*u^13 - 7*u^12 - 182*u^11 + 591*u^10 - 929*u^9 + 949*u^8 - 63*u^7 - 1428*u^6 + 3152*u^5 - 3927*u^4 + 3589*u^3 - 2301*u^2 + 1026*u - 255) * hu
  · change (u) ^ 2 * (u ^ 2 - u + 2) ^ 4 = (u ^ 2 - u + 2) ^ 2
    linear_combination (u^7 - 3*u^6 + 9*u^5 - 12*u^4 + 16*u^3 - 7*u^2 + 4*u + 4) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 4 = (u ^ 2 - u + 2) ^ 4
    linear_combination (0) * hu
  · change (-u^2) ^ 2 * (u ^ 2 - u + 2) ^ 4 = (u ^ 2 - u + 2) ^ 0
    linear_combination (u^9 - 3*u^8 + 9*u^7 - 12*u^6 + 16*u^5 - 7*u^4 + 5*u^3 + 3*u^2 + 2*u + 1) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 2 = (u ^ 2 - u + 2) ^ 2
    linear_combination (0) * hu
  · change (2*u^2 - u + 3) ^ 2 * (u ^ 2 - u + 2) ^ 0 = (u ^ 2 - u + 2) ^ 4
    linear_combination (-u^5 + 3*u^4 - 9*u^3 + 12*u^2 - 12*u + 7) * hu
  · change (-2*u^2 + u - 3) ^ 2 * (u ^ 2 - u + 2) ^ 4 = (u ^ 2 - u + 2) ^ 8
    linear_combination (-u^13 + 7*u^12 - 35*u^11 + 118*u^10 - 319*u^9 + 678*u^8 - 1197*u^7 + 1726*u^6 - 2072*u^5 + 2023*u^4 - 1592*u^3 + 968*u^2 - 416*u + 112) * hu
  · change (u^2 - u + 2) ^ 2 * (u ^ 2 - u + 2) ^ 2 = (u ^ 2 - u + 2) ^ 4
    linear_combination (0) * hu
  · change (u) ^ 2 * (u ^ 2 - u + 2) ^ 4 = (u ^ 2 - u + 2) ^ 2
    linear_combination (u^7 - 3*u^6 + 9*u^5 - 12*u^4 + 16*u^3 - 7*u^2 + 4*u + 4) * hu
  · change (-u^2) ^ 2 * (u ^ 2 - u + 2) ^ 4 = (u ^ 2 - u + 2) ^ 0
    linear_combination (u^9 - 3*u^8 + 9*u^7 - 12*u^6 + 16*u^5 - 7*u^4 + 5*u^3 + 3*u^2 + 2*u + 1) * hu
  · change (-u^2) ^ 2 * (u ^ 2 - u + 2) ^ 8 = (u ^ 2 - u + 2) ^ 4
    linear_combination (u^17 - 7*u^16 + 35*u^15 - 118*u^14 + 323*u^13 - 694*u^12 + 1258*u^11 - 1855*u^10 + 2328*u^9 - 2352*u^8 + 2001*u^7 - 1271*u^6 + 662*u^5 - 167*u^4 + 40*u^3 + 40*u^2 + 16) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 2 = (u ^ 2 - u + 2) ^ 2
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 0 = (u ^ 2 - u + 2) ^ 0
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 8 = (u ^ 2 - u + 2) ^ 8
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 2 = (u ^ 2 - u + 2) ^ 2
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 0 = (u ^ 2 - u + 2) ^ 0
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 8 = (u ^ 2 - u + 2) ^ 8
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 4 = (u ^ 2 - u + 2) ^ 4
    linear_combination (0) * hu
  · change (-2*u^2 + u - 3) ^ 2 * (u ^ 2 - u + 2) ^ 4 = (u ^ 2 - u + 2) ^ 8
    linear_combination (-u^13 + 7*u^12 - 35*u^11 + 118*u^10 - 319*u^9 + 678*u^8 - 1197*u^7 + 1726*u^6 - 2072*u^5 + 2023*u^4 - 1592*u^3 + 968*u^2 - 416*u + 112) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 2 = (u ^ 2 - u + 2) ^ 2
    linear_combination (0) * hu
  · change (-2*u^2 + u - 3) ^ 2 * (u ^ 2 - u + 2) ^ 0 = (u ^ 2 - u + 2) ^ 4
    linear_combination (-u^5 + 3*u^4 - 9*u^3 + 12*u^2 - 12*u + 7) * hu
  · change (u^2) ^ 2 * (u ^ 2 - u + 2) ^ 4 = (u ^ 2 - u + 2) ^ 0
    linear_combination (u^9 - 3*u^8 + 9*u^7 - 12*u^6 + 16*u^5 - 7*u^4 + 5*u^3 + 3*u^2 + 2*u + 1) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 2 = (u ^ 2 - u + 2) ^ 2
    linear_combination (0) * hu
  · change (-2*u^2 + u - 3) ^ 2 * (u ^ 2 - u + 2) ^ 0 = (u ^ 2 - u + 2) ^ 4
    linear_combination (-u^5 + 3*u^4 - 9*u^3 + 12*u^2 - 12*u + 7) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 0 = (u ^ 2 - u + 2) ^ 0
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 8 = (u ^ 2 - u + 2) ^ 8
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 4 = (u ^ 2 - u + 2) ^ 4
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 0 = (u ^ 2 - u + 2) ^ 0
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 8 = (u ^ 2 - u + 2) ^ 8
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 2 = (u ^ 2 - u + 2) ^ 2
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 4 = (u ^ 2 - u + 2) ^ 4
    linear_combination (0) * hu
  · change (u^2 - u + 2) ^ 2 * (u ^ 2 - u + 2) ^ 2 = (u ^ 2 - u + 2) ^ 4
    linear_combination (0) * hu
  · change (-5*u^2 + 2*u - 9) ^ 2 * (u ^ 2 - u + 2) ^ 0 = (u ^ 2 - u + 2) ^ 8
    linear_combination (-u^13 + 7*u^12 - 35*u^11 + 118*u^10 - 323*u^9 + 694*u^8 - 1258*u^7 + 1855*u^6 - 2328*u^5 + 2352*u^4 - 2001*u^3 + 1271*u^2 - 638*u + 175) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 0 = (u ^ 2 - u + 2) ^ 0
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 4 = (u ^ 2 - u + 2) ^ 4
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 8 = (u ^ 2 - u + 2) ^ 8
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 0 = (u ^ 2 - u + 2) ^ 0
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 4 = (u ^ 2 - u + 2) ^ 4
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 8 = (u ^ 2 - u + 2) ^ 8
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 0 = (u ^ 2 - u + 2) ^ 0
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 4 = (u ^ 2 - u + 2) ^ 4
    linear_combination (0) * hu
  · change (1) ^ 2 * (u ^ 2 - u + 2) ^ 4 = (u ^ 2 - u + 2) ^ 4
    linear_combination (0) * hu

/-! ## The shapes -/

/-- The first finite vertex of each tetrahedron. -/
def ffP1 (u : R) : Fin 4 → R :=
  ![-u ^ 2 + u - 1, -8 * u ^ 2 + 4 * u - 14, -8 * u ^ 2 + 4 * u - 14, -3 * u ^ 2 + 2 * u - 5]

/-- The second finite vertex of each tetrahedron. -/
def ffP2 (u : R) : Fin 4 → R := ![u ^ 2 + 2, u ^ 2 + 2, -u ^ 2 + u - 2, u ^ 2 + 2]

/-- `ε = u² − u + 1`. -/
def eps (u : R) : R := u ^ 2 - u + 1

/-- `θ = −(ε + ε²)`. -/
def theta (u : R) : R := -(eps u + eps u ^ 2)

/-- The shapes `θ, ε, ε, θ` of the four tetrahedra. -/
def ffShape (u : R) : Fin 4 → R := ![theta u, eps u, eps u, theta u]

/-- **The four tetrahedra have the shapes `θ, ε, ε, θ`**: the vertices are
`∞, P₁, P₂, P₁ + z (P₂ − P₁)`. -/
theorem ffV_eq {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) (i m : Fin 4) :
    ffV u i m = ![(1, 0), (ffP1 u i, 1), (ffP2 u i, 1),
      (ffP1 u i + ffShape u i * (ffP2 u i - ffP1 u i), 1)] m := by
  fin_cases i <;> fin_cases m <;> first | rfl | skip
  · refine Prod.ext ?_ rfl
    change (-3 * u ^ 2 + 2 * u - 5 : R) = (-u ^ 2 + u - 1) +
      -((u ^ 2 - u + 1) + (u ^ 2 - u + 1) ^ 2) * ((u ^ 2 + 2) - (-u ^ 2 + u - 1))
    linear_combination (2 * u ^ 3 - 3 * u ^ 2 + 6 * u - 2) * hu
  · refine Prod.ext ?_ rfl
    change (-u ^ 2 + u - 2 : R) = (-8 * u ^ 2 + 4 * u - 14) +
      (u ^ 2 - u + 1) * ((u ^ 2 + 2) - (-8 * u ^ 2 + 4 * u - 14))
    linear_combination (4 - 9 * u) * hu
  · refine Prod.ext ?_ rfl
    change (-3 * u ^ 2 + 2 * u - 5 : R) = (-8 * u ^ 2 + 4 * u - 14) +
      (u ^ 2 - u + 1) * ((-u ^ 2 + u - 2) - (-8 * u ^ 2 + 4 * u - 14))
    linear_combination (3 - 7 * u) * hu
  · refine Prod.ext ?_ rfl
    change (-8 * u ^ 2 + 4 * u - 14 : R) = (-3 * u ^ 2 + 2 * u - 5) +
      -((u ^ 2 - u + 1) + (u ^ 2 - u + 1) ^ 2) * ((u ^ 2 + 2) - (-3 * u ^ 2 + 2 * u - 5))
    linear_combination (4 * u ^ 3 - 6 * u ^ 2 + 13 * u - 5) * hu

/-- `P₂ − P₁` is a unit. -/
theorem ffP_isUnit {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) (i : Fin 4) :
    IsUnit (ffP2 u i - ffP1 u i) := by
  fin_cases i
  · refine isUnit_of_mul_eq_one _ (u ^ 2) ?_
    change ((u ^ 2 + 2) - (-u ^ 2 + u - 1)) * u ^ 2 = 1
    linear_combination (2 * u + 1) * hu
  · refine isUnit_of_mul_eq_one _ (-2 * u ^ 2 + 3 * u - 1) ?_
    change ((u ^ 2 + 2) - (-8 * u ^ 2 + 4 * u - 14)) * (-2 * u ^ 2 + 3 * u - 1) = 1
    linear_combination (17 - 18 * u) * hu
  · refine isUnit_of_mul_eq_one _ (2 * u ^ 2 - u) ?_
    change ((-u ^ 2 + u - 2) - (-8 * u ^ 2 + 4 * u - 14)) * (2 * u ^ 2 - u) = 1
    linear_combination (14 * u + 1) * hu
  · refine isUnit_of_mul_eq_one _ (2 * u - 1) ?_
    change ((u ^ 2 + 2) - (-3 * u ^ 2 + 2 * u - 5)) * (2 * u - 1) = 1
    linear_combination 8 * hu

theorem ffPsi_isUnit {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) (i m : Fin 4) :
    IsUnit (ffPsi u i m) :=
  (isUnit_of_mul_eq_one _ u (by linear_combination hu)).pow _

theorem ffV_form (u : R) (i m : Fin 4) : ffV u i m = (1, 0) ∨ ∃ z, ffV u i m = (z, 1) := by
  fin_cases i <;> fin_cases m <;> first | exact Or.inl rfl | exact Or.inr ⟨_, rfl⟩

end Ring

/-! ## The edge equations -/

section Edges
variable {F : Type*} [CommRing F]

/-- The shape parameter at an edge label, for shapes `z, w, w, z` with `z' = 1 − z`, `w' = 1 − w`:
`z`, `1/(1 − z)` and `1 − 1/z = −(1 − z)/z`. -/
def edgeParam (z z' w w' : Fˣ) (f : Fin 4 × Fin 3) : Additive Fˣ :=
  .ofMul (![![z, z'⁻¹, -(z' * z⁻¹)], ![w, w'⁻¹, -(w' * w⁻¹)], ![w, w'⁻¹, -(w' * w⁻¹)],
    ![z, z'⁻¹, -(z' * z⁻¹)]] f.1 f.2)

/-- **The gluing equations.** The product of the shape parameters is `1` around every edge if and only
if `w (1 − z)² (1 − w) = 1` and `(1 − z) w² = −z`. -/
theorem edge_equations (z z' w w' : Fˣ) :
    (∀ r, cycleSum ffGluing (edgeParam z z' w w') (ffReps r) (ffPeriod r) = 0) ↔
      w * z' ^ 2 * w' = 1 ∧ z' * w ^ 2 = -z := by
  have hu : (w * z' ^ 2 * w' = 1 ∧ z' * w ^ 2 = -z) ↔
      ((w : F) * (z' : F) ^ 2 * (w' : F) = 1 ∧ (z' : F) * (w : F) ^ 2 = -(z : F)) := by
    simp only [Units.ext_iff, Units.val_mul, Units.val_pow_eq_pow_val, Units.val_neg, Units.val_one]
  rw [hu]
  have key : ∀ (r : Fin 8) (p : Fˣ), cycleSum ffGluing (edgeParam z z' w w') (ffReps r) (ffPeriod r) = .ofMul p →
      (cycleSum ffGluing (edgeParam z z' w w') (ffReps r) (ffPeriod r) = 0 ↔ (p : F) = 1) := fun r p h => by
    rw [h, ofMul_eq_zero, Units.val_eq_one]
  have zi : (z : F) * (z⁻¹ : Fˣ) = 1 := z.mul_inv
  have zi' : (z' : F) * (z'⁻¹ : Fˣ) = 1 := z'.mul_inv
  have wi : (w : F) * (w⁻¹ : Fˣ) = 1 := w.mul_inv
  have wi' : (w' : F) * (w'⁻¹ : Fˣ) = 1 := w'.mul_inv
  have e0 := key 0 (z * w'⁻¹ * (-(w' * w⁻¹)) * w * z'⁻¹ * (-(z' * z⁻¹))) (by
    rw [cycleSum_eq, show ffPeriod 0 = 6 from rfl, ffGluing_keys_0]
    change Additive.ofMul (z) + (Additive.ofMul (w'⁻¹) + (Additive.ofMul (-(w' * w⁻¹)) + (Additive.ofMul (w) + (Additive.ofMul (z'⁻¹) + (Additive.ofMul (-(z' * z⁻¹)) + 0))))) = _
    simp only [add_zero, ← ofMul_mul, mul_assoc])
  have e1 := key 1 (z'⁻¹ * w * (-(w' * w⁻¹)) * w'⁻¹ * z * (-(z' * z⁻¹))) (by
    rw [cycleSum_eq, show ffPeriod 1 = 6 from rfl, ffGluing_keys_1]
    change Additive.ofMul (z'⁻¹) + (Additive.ofMul (w) + (Additive.ofMul (-(w' * w⁻¹)) + (Additive.ofMul (w'⁻¹) + (Additive.ofMul (z) + (Additive.ofMul (-(z' * z⁻¹)) + 0))))) = _
    simp only [add_zero, ← ofMul_mul, mul_assoc])
  have e2 := key 2 ((-(z' * z⁻¹)) * (-(w' * w⁻¹)) * z * z * w * (-(w' * w⁻¹)) * w'⁻¹) (by
    rw [cycleSum_eq, show ffPeriod 2 = 7 from rfl, ffGluing_keys_2]
    change Additive.ofMul (-(z' * z⁻¹)) + (Additive.ofMul (-(w' * w⁻¹)) + (Additive.ofMul (z) + (Additive.ofMul (z) + (Additive.ofMul (w) + (Additive.ofMul (-(w' * w⁻¹)) + (Additive.ofMul (w'⁻¹) + 0)))))) = _
    simp only [add_zero, ← ofMul_mul, mul_assoc])
  have e3 := key 3 ((-(z' * z⁻¹)) * z * (-(w' * w⁻¹)) * z'⁻¹ * z'⁻¹ * w'⁻¹ * w'⁻¹ * z'⁻¹) (by
    rw [cycleSum_eq, show ffPeriod 3 = 8 from rfl, ffGluing_keys_3]
    change Additive.ofMul (-(z' * z⁻¹)) + (Additive.ofMul (z) + (Additive.ofMul (-(w' * w⁻¹)) + (Additive.ofMul (z'⁻¹) + (Additive.ofMul (z'⁻¹) + (Additive.ofMul (w'⁻¹) + (Additive.ofMul (w'⁻¹) + (Additive.ofMul (z'⁻¹) + 0))))))) = _
    simp only [add_zero, ← ofMul_mul, mul_assoc])
  have e4 := key 4 ((-(z' * z⁻¹)) * z'⁻¹ * w'⁻¹ * w'⁻¹ * z'⁻¹ * z'⁻¹ * (-(w' * w⁻¹)) * z) (by
    rw [cycleSum_eq, show ffPeriod 4 = 8 from rfl, ffGluing_keys_4]
    change Additive.ofMul (-(z' * z⁻¹)) + (Additive.ofMul (z'⁻¹) + (Additive.ofMul (w'⁻¹) + (Additive.ofMul (w'⁻¹) + (Additive.ofMul (z'⁻¹) + (Additive.ofMul (z'⁻¹) + (Additive.ofMul (-(w' * w⁻¹)) + (Additive.ofMul (z) + 0))))))) = _
    simp only [add_zero, ← ofMul_mul, mul_assoc])
  have e5 := key 5 (z * z * (-(w' * w⁻¹)) * (-(z' * z⁻¹)) * w'⁻¹ * (-(w' * w⁻¹)) * w) (by
    rw [cycleSum_eq, show ffPeriod 5 = 7 from rfl, ffGluing_keys_5]
    change Additive.ofMul (z) + (Additive.ofMul (z) + (Additive.ofMul (-(w' * w⁻¹)) + (Additive.ofMul (-(z' * z⁻¹)) + (Additive.ofMul (w'⁻¹) + (Additive.ofMul (-(w' * w⁻¹)) + (Additive.ofMul (w) + 0)))))) = _
    simp only [add_zero, ← ofMul_mul, mul_assoc])
  have e6 := key 6 (w * w * (-(z' * z⁻¹))) (by
    rw [cycleSum_eq, show ffPeriod 6 = 3 from rfl, ffGluing_keys_6]
    change Additive.ofMul (w) + (Additive.ofMul (w) + (Additive.ofMul (-(z' * z⁻¹)) + 0)) = _
    simp only [add_zero, ← ofMul_mul, mul_assoc])
  have e7 := key 7 (w * (-(z' * z⁻¹)) * w) (by
    rw [cycleSum_eq, show ffPeriod 7 = 3 from rfl, ffGluing_keys_7]
    change Additive.ofMul (w) + (Additive.ofMul (-(z' * z⁻¹)) + (Additive.ofMul (w) + 0)) = _
    simp only [add_zero, ← ofMul_mul, mul_assoc])
  simp only [Units.val_mul, Units.val_neg] at e0 e1 e2 e3 e4 e5 e6 e7
  generalize ((z⁻¹ : Fˣ) : F) = a at *
  generalize ((z'⁻¹ : Fˣ) : F) = a' at *
  generalize ((w⁻¹ : Fˣ) : F) = b at *
  generalize ((w'⁻¹ : Fˣ) : F) = b' at *
  generalize (z : F) = z at *
  generalize (z' : F) = z' at *
  generalize (w : F) = w at *
  generalize (w' : F) = w' at *
  constructor
  · intro h
    have h3 := e3.1 (h 3)
    have h6 := e6.1 (h 6)
    clear e0 e1 e2 e3 e4 e5 e6 e7 h key
    constructor <;> grobner
  · rintro ⟨h1, h2⟩ r
    fin_cases r
    · refine e0.2 ?_; clear e0 e1 e2 e3 e4 e5 e6 e7 key; grobner
    · refine e1.2 ?_; clear e0 e1 e2 e3 e4 e5 e6 e7 key; grobner
    · refine e2.2 ?_; clear e0 e1 e2 e3 e4 e5 e6 e7 key; grobner
    · refine e3.2 ?_; clear e0 e1 e2 e3 e4 e5 e6 e7 key; grobner
    · refine e4.2 ?_; clear e0 e1 e2 e3 e4 e5 e6 e7 key; grobner
    · refine e5.2 ?_; clear e0 e1 e2 e3 e4 e5 e6 e7 key; grobner
    · refine e6.2 ?_; clear e0 e1 e2 e3 e4 e5 e6 e7 key; grobner
    · refine e7.2 ?_; clear e0 e1 e2 e3 e4 e5 e6 e7 key; grobner

end Edges

/-! ## Developing the four tetrahedra -/

section Reach
variable {H : Type*} [Group H] (x y : H)

/-- Every tetrahedron is reached from tetrahedron `0` across faces with trivial pairing. -/
theorem ffReach_from_zero (i : Fin 4) :
    Reach ffGluing (fun i k => wordVal x y (ffWord i k)) 0 i 1 := by
  have h3 : Reach ffGluing (fun i k => wordVal x y (ffWord i k)) 0 3 1 :=
    Reach.step_one (i := 0) (k := 1) rfl Reach.base
  fin_cases i
  · exact Reach.base
  · exact Reach.step_one (i := 3) (k := 1) rfl h3
  · exact Reach.step_one (i := 3) (k := 2) rfl h3
  · exact h3

/-- Tetrahedron `0` is reached from every tetrahedron across faces with trivial pairing. -/
theorem ffReach_to_zero (j : Fin 4) (h : H)
    (hr : Reach ffGluing (fun i k => wordVal x y (ffWord i k)) 0 j h) :
    Reach ffGluing (fun i k => wordVal x y (ffWord i k)) 0 0 h := by
  have h3 : ∀ h, Reach ffGluing (fun i k => wordVal x y (ffWord i k)) 0 3 h →
      Reach ffGluing (fun i k => wordVal x y (ffWord i k)) 0 0 h := fun h hr =>
    Reach.step_one (i := 3) (k := 3) rfl hr
  fin_cases j
  · exact hr
  · exact h3 h (Reach.step_one (i := 1) (k := 3) rfl hr)
  · exact h3 h (Reach.step_one (i := 2) (k := 2) rfl hr)
  · exact h3 h hr

/-- **The face pairings generate the group of the two generators.** -/
theorem closure_ffWord :
    Subgroup.closure (Set.range fun f : Fin 4 × Fin 4 => wordVal x y (ffWord f.1 f.2)) =
      Subgroup.closure {x, y} := by
  have m : ∀ i k, wordVal x y (ffWord i k) ∈
      Subgroup.closure (Set.range fun f : Fin 4 × Fin 4 => wordVal x y (ffWord f.1 f.2)) :=
    fun i k => Subgroup.subset_closure ⟨(i, k), rfl⟩
  have eX : x = wordVal x y (ffWord 2 1) * wordVal x y (ffWord 1 1) := by
    simp [ffWord, wordVal, letterVal, mul_assoc]
  have eY : y = wordVal x y (ffWord 0 0) * wordVal x y (ffWord 1 1) * x⁻¹ * x⁻¹ := by
    simp [ffWord, wordVal, letterVal, mul_assoc]
  have hx := mul_mem (m 2 1) (m 1 1)
  rw [← eX] at hx
  have hy := mul_mem (mul_mem (mul_mem (m 0 0) (m 1 1)) (inv_mem hx)) (inv_mem hx)
  rw [← eY] at hy
  refine le_antisymm ((Subgroup.closure_le _).2 ?_) ((Subgroup.closure_le _).2 ?_)
  · rintro _ ⟨f, rfl⟩
    have hx' : x ∈ Subgroup.closure {x, y} := Subgroup.subset_closure (by simp)
    have hy' : y ∈ Subgroup.closure {x, y} := Subgroup.subset_closure (by simp)
    refine Subgroup.list_prod_mem _ fun a ha => ?_
    obtain ⟨l, -, rfl⟩ := List.mem_map.1 ha
    cases l
    exacts [hx', inv_mem hx', hy', inv_mem hy']
  · rintro _ (rfl | rfl)
    exacts [hx, hy]

end Reach

end QOU.Core.FiveTwoFourTetrahedra
