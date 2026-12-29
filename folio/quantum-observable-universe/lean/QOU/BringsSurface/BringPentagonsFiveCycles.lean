import QOU.BringsSurface.BringRegularMap
import QOU.BringsSurface.BringLiftedTriangulation
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Tactic.Group

/-!
# Bring's 24 pentagons are the 24 five-cycles, and how they lie over the icosahedron

Bring's surface carries a tiling by 24 pentagons, four at each of its 30 vertices. Its darts are the
elements of `S₅` (`QOU.BringRegularMap`): right multiplication by `S` turns about a vertex, right
multiplication by `A * S` turns about a pentagon, and `S₅` acts by left multiplication.

* `face g = g (A S) g⁻¹` names the pentagon of the dart `g` by a five-cycle. Two darts have the same
  name exactly when they lie on the same pentagon (`face_eq_iff`), and every five-cycle occurs
  (`face_surjective`). So the pentagons are the 24 five-cycles, and `S₅` acts by conjugation.
* `vert g = g S g⁻¹` names the 30 vertices by the 30 four-cycles in the same way (`vert_eq_iff`,
  `vert_surjective`).
* Even permutations split the pentagons into two classes of 12 (`Ram` and its complement), and odd
  permutations exchange them (`ram_conj_even`, `ram_conj_odd`, `card_ram`).
* `proj`, equal to `x` on `Ram` and to `x²` off it, sends pentagons to the 12 icosahedron vertices.
  It commutes with even permutations (`proj_conj`) and takes each value once on each class
  (`proj_fibre`).
* Each vertex of the tiling has two corners in `Ram` and two outside it, and the half-turn about the
  vertex exchanges the two in each pair (`corners`, `halfTurn_swaps`). It is the only non-trivial
  even permutation fixing the vertex (`vert_stabiliser`).
* `label` compares this with `QOU.Brings.LiftedTriangulation`, the triangulated 3-sheeted cover of the
  icosahedron. The 60 triangles there are the squares of the dual tiling, each cut along the diagonal
  that joins its two corners in `Ram` (`triangle_mem`, `triangle_injective`). `Ram` is the set of
  ramified vertices (`label_ram`), and `proj` is the covering map `v ↦ v % 12` (`label_proj`).

So the 24 pentagon centres are the full fibres over the 12 icosahedron vertices, one ramified and one
unramified point in each, and each of the 30 tiling vertices is the midpoint of an edge joining two
ramified points. That the covering map is the holomorphic degree-3 map of Bring's curve is not proved
here.
-/

namespace QOU.BringsSurface.BringPentagonsFiveCycles

open Equiv QOU.BringRegularMap QOU.Brings.LiftedTriangulation

/-- The turn about a pentagon. -/
def R : Perm (Fin 5) := A * S

/-- The pentagon of the dart `g`, named by a five-cycle. -/
def face (g : Perm (Fin 5)) : Perm (Fin 5) := g * R * g⁻¹

/-- The vertex of the dart `g`, named by a four-cycle. -/
def vert (g : Perm (Fin 5)) : Perm (Fin 5) := g * S * g⁻¹

/-- `S₅` acts on pentagons by conjugation. -/
theorem face_mul (h g : Perm (Fin 5)) : face (h * g) = h * face g * h⁻¹ := by
  simp only [face]; group

/-- `S₅` acts on vertices by conjugation. -/
theorem vert_mul (h g : Perm (Fin 5)) : vert (h * g) = h * vert g * h⁻¹ := by
  simp only [vert]; group

theorem centraliser_R : ∀ h : Perm (Fin 5), h * R * h⁻¹ = R ↔ ∃ k : Fin 5, h = R ^ (k : ℕ) := by
  decide +kernel

theorem centraliser_S : ∀ h : Perm (Fin 5), h * S * h⁻¹ = S ↔ ∃ k : Fin 4, h = S ^ (k : ℕ) := by
  decide +kernel

theorem conj_eq_iff (x g h : Perm (Fin 5)) :
    g * x * g⁻¹ = h * x * h⁻¹ ↔ (g⁻¹ * h) * x * (g⁻¹ * h)⁻¹ = x := by
  constructor <;> intro e
  · calc (g⁻¹ * h) * x * (g⁻¹ * h)⁻¹ = g⁻¹ * (h * x * h⁻¹) * g := by group
      _ = g⁻¹ * (g * x * g⁻¹) * g := by rw [e]
      _ = x := by group
  · calc g * x * g⁻¹ = g * ((g⁻¹ * h) * x * (g⁻¹ * h)⁻¹) * g⁻¹ := by rw [e]
      _ = h * x * h⁻¹ := by group

/-- Two darts have the same five-cycle exactly when a turn about the pentagon joins them. -/
theorem face_eq_iff (g h : Perm (Fin 5)) :
    face g = face h ↔ ∃ k : Fin 5, h = g * R ^ (k : ℕ) := by
  simp only [face, conj_eq_iff, centraliser_R, inv_mul_eq_iff_eq_mul]

/-- Two darts have the same four-cycle exactly when a turn about the vertex joins them. -/
theorem vert_eq_iff (g h : Perm (Fin 5)) :
    vert g = vert h ↔ ∃ k : Fin 4, h = g * S ^ (k : ℕ) := by
  simp only [vert, conj_eq_iff, centraliser_S, inv_mul_eq_iff_eq_mul]

/-- The five-cycles are the elements of order five. -/
def IsFive (x : Perm (Fin 5)) : Prop := x ^ 5 = 1 ∧ x ≠ 1

instance : DecidablePred IsFive := fun _ => inferInstanceAs (Decidable (_ ∧ _))

/-- The four-cycles are the elements of order four. -/
def IsFour (x : Perm (Fin 5)) : Prop := x ^ 4 = 1 ∧ x ^ 2 ≠ 1

instance : DecidablePred IsFour := fun _ => inferInstanceAs (Decidable (_ ∧ _))

/-- Every pentagon is a five-cycle and every five-cycle is a pentagon. -/
theorem face_surjective : ∀ x : Perm (Fin 5), IsFive x ↔ ∃ g, face g = x := by decide +kernel

/-- Every vertex is a four-cycle and every four-cycle is a vertex. -/
theorem vert_surjective : ∀ x : Perm (Fin 5), IsFour x ↔ ∃ g, vert g = x := by decide +kernel

theorem card_five : (Finset.univ.filter IsFive).card = 24 := by decide +kernel

theorem card_four : (Finset.univ.filter IsFour).card = 30 := by decide +kernel

/-! ## The two halves -/

/-- The pentagons conjugate to `R` by an even permutation. -/
def Ram (x : Perm (Fin 5)) : Prop := ∃ g : Perm (Fin 5), Perm.sign g = 1 ∧ face g = x

/-- The five-cycle at each vertex of `LiftedTriangulation`, as its list of values. -/
def names : List (List (Fin 5)) :=
  [[2, 4, 3, 1, 0], [3, 2, 4, 1, 0], [2, 0, 4, 1, 3], [3, 2, 0, 4, 1], [4, 0, 1, 2, 3], [1, 4,
   3, 0, 2], [2, 4, 1, 0, 3], [1, 2, 3, 4, 0], [3, 0, 4, 2, 1], [4, 3, 0, 2, 1], [4, 3, 1, 0,
   2], [1, 3, 0, 4, 2], [1, 2, 4, 0, 3], [2, 0, 3, 4, 1], [3, 4, 1, 2, 0], [1, 3, 4, 2, 0], [2,
   3, 4, 0, 1], [2, 3, 1, 4, 0], [4, 0, 3, 1, 2], [3, 4, 0, 1, 2], [4, 2, 0, 1, 3], [3, 0, 1, 4,
   2], [1, 4, 0, 2, 3], [4, 2, 3, 0, 1]]

/-- The vertex of `LiftedTriangulation` named by a five-cycle. -/
def label (x : Perm (Fin 5)) : ℕ := names.idxOf ((List.finRange 5).map x)

/-- `Ram` is the set of ramified vertices of `LiftedTriangulation`. -/
theorem label_ram : ∀ x : Perm (Fin 5), label x < 12 ↔ Ram x := by
  unfold Ram; decide +kernel

instance : DecidablePred Ram := fun x => decidable_of_iff _ (label_ram x)

/-- The pentagon of a dart lies in `Ram` exactly when the dart is even. -/
theorem ram_face : ∀ g : Perm (Fin 5), Ram (face g) ↔ Perm.sign g = 1 := by
  intro g
  refine ⟨?_, fun h => ⟨g, h, rfl⟩⟩
  rintro ⟨h, hh, e⟩
  obtain ⟨k, rfl⟩ := (face_eq_iff h g).1 e
  have hR : Perm.sign R = 1 := by decide
  rw [Perm.sign_mul, map_pow, hR, hh, one_pow, one_mul]

/-- Each half has 12 pentagons. -/
theorem card_ram : (Finset.univ.filter Ram).card = 12 ∧
    (Finset.univ.filter fun x => IsFive x ∧ ¬ Ram x).card = 12 := by decide +kernel

/-- Even permutations preserve the halves. -/
theorem ram_conj_even {g x : Perm (Fin 5)} (hx : IsFive x) (hg : Perm.sign g = 1) :
    Ram (g * x * g⁻¹) ↔ Ram x := by
  obtain ⟨d, rfl⟩ := (face_surjective x).1 hx
  rw [← face_mul, ram_face, ram_face, Perm.sign_mul, hg, one_mul]

/-- Odd permutations exchange the halves. -/
theorem ram_conj_odd {g x : Perm (Fin 5)} (hx : IsFive x) (hg : Perm.sign g = -1) :
    Ram (g * x * g⁻¹) ↔ ¬ Ram x := by
  obtain ⟨d, rfl⟩ := (face_surjective x).1 hx
  rw [← face_mul, ram_face, ram_face, Perm.sign_mul, hg]
  rcases Int.units_eq_one_or (Perm.sign d) with h | h <;> rw [h] <;> decide

/-! ## The map to the 12 icosahedron vertices -/

/-- The covering map on pentagon centres. The icosahedron vertices are named by `Ram`. -/
def proj (x : Perm (Fin 5)) : Perm (Fin 5) := if Ram x then x else x ^ 2

/-- `proj` commutes with even permutations. -/
theorem proj_conj {g x : Perm (Fin 5)} (hx : IsFive x) (hg : Perm.sign g = 1) :
    proj (g * x * g⁻¹) = g * proj x * g⁻¹ := by
  simp only [proj, ram_conj_even hx hg]
  split_ifs
  · rfl
  · rw [pow_two, pow_two]; group

/-- Over each icosahedron vertex lie exactly two pentagon centres, one in each half. -/
theorem proj_fibre : ∀ y : Perm (Fin 5), Ram y →
    (Finset.univ.filter fun x => Ram x ∧ proj x = y).card = 1 ∧
      (Finset.univ.filter fun x => (IsFive x ∧ ¬ Ram x) ∧ proj x = y).card = 1 := by
  decide +kernel

theorem proj_ram : ∀ x : Perm (Fin 5), IsFive x → Ram (proj x) := by decide +kernel

/-! ## The 30 vertices -/

/-- Going round a vertex, the corners alternate between the two halves. -/
theorem corners (g : Perm (Fin 5)) : Ram (face (g * S)) ↔ ¬ Ram (face g) := by
  have hS : Perm.sign S = -1 := by decide
  rw [ram_face, ram_face, Perm.sign_mul, hS]
  rcases Int.units_eq_one_or (Perm.sign g) with h | h <;> rw [h] <;> decide

theorem vert_sq (g : Perm (Fin 5)) : vert g ^ 2 = g * S ^ 2 * g⁻¹ := by
  rw [vert, pow_two, pow_two]; group

/-- The half-turn about a vertex exchanges opposite corners. -/
theorem halfTurn_swaps (g : Perm (Fin 5)) :
    vert g ^ 2 * face g * (vert g ^ 2)⁻¹ = face (g * S ^ 2) := by
  rw [vert_sq, face, face]; group

theorem vert_stabiliser_one : ∀ h : Perm (Fin 5), Perm.sign h = 1 →
    (h * S * h⁻¹ = S ↔ h = 1 ∨ h = S ^ 2) := by decide +kernel

/-- The even permutations fixing a vertex are the identity and the half-turn. -/
theorem vert_stabiliser {g h : Perm (Fin 5)} (hh : Perm.sign h = 1) :
    h * vert g * h⁻¹ = vert g ↔ h = 1 ∨ h = vert g ^ 2 := by
  have key := vert_stabiliser_one (g⁻¹ * h * g) (by
    rw [Perm.sign_mul, Perm.sign_mul, Perm.sign_inv, hh, mul_one, Int.units_mul_self])
  have e1 : h * vert g * h⁻¹ = vert g ↔ (g⁻¹ * h * g) * S * (g⁻¹ * h * g)⁻¹ = S := by
    rw [← vert_mul, eq_comm, vert, vert, conj_eq_iff, ← mul_assoc]
  have e2 : g⁻¹ * h * g = 1 ↔ h = 1 := by
    rw [mul_eq_one_iff_eq_inv, mul_eq_left]
  have e3 : g⁻¹ * h * g = S ^ 2 ↔ h = vert g ^ 2 := by
    rw [vert_sq, eq_mul_inv_iff_mul_eq, mul_assoc, inv_mul_eq_iff_eq_mul]
  rw [e1, key, e2, e3]

/-- Even permutations act transitively on the 30 vertices. -/
theorem vert_transitive : ∀ x : Perm (Fin 5), IsFour x →
    ∃ g : Perm (Fin 5), Perm.sign g = 1 ∧ vert g = x := by decide +kernel

/-! ## Comparison with the triangulated cover of the icosahedron -/

theorem label_lt : ∀ x : Perm (Fin 5), label x < 24 ↔ IsFive x := by decide +kernel

theorem label_injective : ∀ v < 24, (Finset.univ.filter fun x => label x = v).card = 1 := by
  decide +kernel

/-- `proj` is the covering map `v ↦ v % 12`. -/
theorem label_proj : ∀ x : Perm (Fin 5), IsFive x → label (proj x) = label x % 12 := by
  decide +kernel

/-- The triangle at an odd dart `g`: the pentagon of `g` and its two neighbours at the vertex. -/
def triangle (g : Perm (Fin 5)) : List ℕ :=
  [label (face g), label (face (g * S)), label (face (g * S⁻¹))]

/-- Every such triangle is a triangle of the cover. -/
theorem triangle_mem : ∀ g : Perm (Fin 5), Perm.sign g = -1 →
    triangles.any (sameCyc (triangle g)) := by decide +kernel

/-- Every triangle of the cover comes from exactly one odd dart. -/
theorem triangle_injective : ∀ t ∈ triangles,
    (Finset.univ.filter fun g : Perm (Fin 5) => Perm.sign g = -1 ∧ sameCyc (triangle g) t).card = 1 := by
  decide +kernel

end QOU.BringsSurface.BringPentagonsFiveCycles
