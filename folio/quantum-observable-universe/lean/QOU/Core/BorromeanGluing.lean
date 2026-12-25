import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import QOU.Core.IdealGluingCyclesMap
import QOU.Core.RileyKnotGroups
import HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure

/-!
# The Borromean rings: two ideal octahedra over the Gaussian integers

The group of a closed braid, by Artin's theorem, has one generator per strand and one relation
`β(xᵢ) = xᵢ` per strand, where `β` acts on the free group by Artin's automorphisms. For the
braid `(σ₀σ₁⁻¹)³` this is the group of the Borromean rings. Here everything is stated over `ℤ[i]`
and checked by evaluation:

* `artinWord`: Artin's action of a signed braid word on triples of elements of any group;
* `borromeanHolonomy`: the representation of the Borromean group in `SL(2, ℤ[i])` with
  parabolic meridians
  `A = [[2, −i], [−i, 0]]`, `B = [[1 − i, i], [−i, 1 + i]]`, `C = [[1, −2], [0, 1]]`, written in
  Riley's generators `X = [[1, 1], [0, 1]]` and `Y(u) = [[1, 0], [−u, 1]]`;
* `bGluing`: two regular ideal octahedra, each cut along an axis through `∞` into four ideal
  tetrahedra, with their face pairings. The first octahedron has the vertices
  `∞, 0, 1, 1 + i, i, (1 + i)/2`, the second is its translate by `−1`;
* the hypotheses of Poincaré's polyhedron theorem that are not archimedean: face pairings
  (`bFace`), edge cycles (`bCycle`) with trivial holonomy (`bHol`), the cusp potential (`bCusp`),
  and the pairings generate the image of the holonomy (`bPairGroup`).

The octahedral decomposition is Thurston's; the coordinates and the pairing words were computed
for this file and are checked here.

-- Ref: [thurston1978] Ch. 6 (the Borromean rings complement as two ideal octahedra)
-- Ref: [ratcliffe] §11.2 (cycle conditions of Poincaré's fundamental polyhedron theorem)
-/

set_option linter.style.longLine false

namespace QOU.Core.BorromeanGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles
open QOU.Core.RileyKnotGroups
open scoped MatrixGroups
open HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure

/-! ## §1 — the group of a closed three-strand braid -/

section Artin

variable {H K : Type*} [Group H] [Group K]

/-- **Artin's action of `σᵢ^{±1}`** on triples: `σᵢ` sends `(xᵢ, xᵢ₊₁)` to
`(xᵢ xᵢ₊₁ xᵢ⁻¹, xᵢ)`, and `σᵢ⁻¹` undoes it. -/
def artinStep : Fin 2 × Bool → (Fin 3 → H) → Fin 3 → H
  | (0, true), x => ![x 0 * x 1 * (x 0)⁻¹, x 0, x 2]
  | (0, false), x => ![x 1, (x 1)⁻¹ * x 0 * x 1, x 2]
  | (1, true), x => ![x 0, x 1 * x 2 * (x 1)⁻¹, x 1]
  | (1, false), x => ![x 0, x 2, (x 2)⁻¹ * x 1 * x 2]

/-- Artin's action of a signed braid word on triples. -/
def artinWord (w : List (Fin 2 × Bool)) (x : Fin 3 → H) : Fin 3 → H :=
  w.foldl (fun y s => artinStep s y) x

theorem artinStep_map (f : H →* K) (s : Fin 2 × Bool) (x : Fin 3 → H) :
    artinStep s (fun j => f (x j)) = fun j => f (artinStep s x j) := by
  obtain ⟨i, b⟩ := s
  funext j
  fin_cases i <;> cases b <;> fin_cases j <;> simp [artinStep]

/-- Artin's action commutes with homomorphisms. -/
theorem artinWord_map (f : H →* K) (w : List (Fin 2 × Bool)) :
    ∀ x : Fin 3 → H, artinWord w (fun j => f (x j)) = fun j => f (artinWord w x j) := by
  induction w with
  | nil => intro x; rfl
  | cons s w ih =>
    intro x
    show artinWord w (artinStep s fun j => f (x j)) = _
    rw [artinStep_map, ih]
    rfl

/-- **The relations `β(xᵢ) = xᵢ` of the group of the closure of a three-strand braid.** -/
def closureRelators (w : List (Fin 2 × Bool)) : Set (FreeGroup (Fin 3)) :=
  Set.range fun i => artinWord w FreeGroup.of i * (FreeGroup.of i)⁻¹

/-- **The Borromean group**, from the braid word `(σ₀σ₁⁻¹)³`. -/
abbrev BorromeanGroup : Type := PresentedGroup (closureRelators borromeanSignedWord)

/-- A triple fixed by the braid gives a representation of the group of its closure. -/
theorem lift_closureRelators {w : List (Fin 2 × Bool)} {x : Fin 3 → H}
    (hx : artinWord w x = x) : ∀ r ∈ closureRelators w, FreeGroup.lift x r = 1 := by
  rintro _ ⟨i, rfl⟩
  have h := congrFun (artinWord_map (FreeGroup.lift x) w FreeGroup.of) i
  simp only [FreeGroup.lift_apply_of] at h
  rw [map_mul, map_inv, ← h, FreeGroup.lift_apply_of]
  exact mul_inv_eq_one.mpr (congrFun hx i)

end Artin

/-! ## §2 — the holonomy in `SL(2, ℤ[i])` -/

/-- `SL(2, ℤ[i])`. -/
abbrev SLGauss : Type := SL(2, GaussianInt)

instance : DecidableEq SLGauss := fun a b => decidable_of_iff (a.1 = b.1) Subtype.ext_iff.symm

/-- The translation `T(u) = [[1, u], [0, 1]]`, as the conjugate of `Y(u)` by the rotation
`X Y(1) X`. -/
def bT (u : GaussianInt) : SLGauss := rX * rY 1 * rX * rY u * (rX * rY 1 * rX)⁻¹

/-- The meridian `A`, parabolic with fixed point `i`: the conjugate of `Y(i)` by `T(i)`. -/
def bA : SLGauss := bT ⟨0, 1⟩ * rY ⟨0, 1⟩ * (bT ⟨0, 1⟩)⁻¹

/-- The meridian `B`, parabolic with fixed point `1`: the conjugate of `Y(i)` by `X`. -/
def bB : SLGauss := rX * rY ⟨0, 1⟩ * rX⁻¹

/-- The meridian `C`, the translation by `−2`. -/
def bC : SLGauss := (rX * rX)⁻¹

/-- The entries of the meridians, row by row. -/
theorem bMeridian_entries :
    (fun j k => bA.1 j k) = ![![⟨2, 0⟩, ⟨0, -1⟩], ![⟨0, -1⟩, ⟨0, 0⟩]] ∧
    (fun j k => bB.1 j k) = ![![⟨1, -1⟩, ⟨0, 1⟩], ![⟨0, -1⟩, ⟨1, 1⟩]] ∧
    (fun j k => bC.1 j k) = ![![⟨1, 0⟩, ⟨-2, 0⟩], ![⟨0, 0⟩, ⟨1, 0⟩]] := by decide +kernel

/-- **The braid `(σ₀σ₁⁻¹)³` fixes the triple `(A, B, C)`.** -/
theorem bMeridians_fixed : artinWord borromeanSignedWord ![bA, bB, bC] = ![bA, bB, bC] := by
  decide +kernel

/-- **The holonomy of the Borromean group in `SL(2, ℤ[i])`.** -/
def borromeanHolonomy : BorromeanGroup →* SLGauss :=
  PresentedGroup.toGroup (lift_closureRelators bMeridians_fixed)

/-- The image of the holonomy is generated by the three meridians. -/
theorem borromeanHolonomy_range :
    borromeanHolonomy.range = Subgroup.closure (Set.range ![bA, bB, bC]) := by
  rw [MonoidHom.range_eq_map, ← PresentedGroup.closure_range_of, MonoidHom.map_closure,
    ← Set.range_comp]
  exact congrArg (fun f => Subgroup.closure (Set.range f))
    (funext fun _ => PresentedGroup.toGroup.of _)

/-! ## §3 — two octahedra, eight tetrahedra -/

/-- **The face pairing of the eight tetrahedra.** Faces `2` and `3` glue the four tetrahedra of
an octahedron around its axis. -/
def bGluing : Gluing 8 where
  partner := ![![(5, 0), (1, 0), (1, 3), (3, 2)], ![(0, 1), (4, 1), (2, 3), (0, 2)], ![(7, 0), (3, 0), (3, 3), (1, 2)], ![(2, 1), (6, 1), (0, 3), (2, 2)], ![(5, 1), (1, 1), (5, 3), (7, 2)], ![(0, 0), (4, 0), (6, 3), (4, 2)], ![(7, 1), (3, 1), (7, 3), (5, 2)], ![(2, 0), (6, 0), (4, 3), (6, 2)]]
  perm := ![![![0, 1, 3, 2], ![3, 0, 1, 2], ![0, 1, 3, 2], ![0, 1, 3, 2]],
    ![![1, 2, 3, 0], ![0, 1, 3, 2], ![0, 1, 3, 2], ![0, 1, 3, 2]],
    ![![0, 1, 3, 2], ![3, 0, 1, 2], ![0, 1, 3, 2], ![0, 1, 3, 2]],
    ![![1, 2, 3, 0], ![0, 1, 3, 2], ![0, 1, 3, 2], ![0, 1, 3, 2]],
    ![![1, 3, 0, 2], ![0, 1, 3, 2], ![0, 1, 3, 2], ![0, 1, 3, 2]],
    ![![0, 1, 3, 2], ![2, 0, 3, 1], ![0, 1, 3, 2], ![0, 1, 3, 2]],
    ![![1, 3, 0, 2], ![0, 1, 3, 2], ![0, 1, 3, 2], ![0, 1, 3, 2]],
    ![![0, 1, 3, 2], ![2, 0, 3, 1], ![0, 1, 3, 2], ![0, 1, 3, 2]]]

/-- The face-pairing elements, as words in three elements `a, b, c` of a group. -/
def bWord {H : Type*} [Group H] (a b c : H) : Fin 8 → Fin 4 → H :=
  ![![a⁻¹ * c * a, b, 1, 1],
    ![b⁻¹, c, 1, 1],
    ![c * b * c⁻¹ * b⁻¹, a⁻¹, 1, 1],
    ![a, 1, 1, 1],
    ![c * b⁻¹ * c⁻¹, c⁻¹, 1, 1],
    ![a⁻¹ * c⁻¹ * a, c * b * c⁻¹, 1, 1],
    ![a, 1, 1, 1],
    ![b * c * b⁻¹ * c⁻¹, a⁻¹, 1, 1]]

theorem bWord_map {H K : Type*} [Group H] [Group K] (f : H →* K) (a b c : H) (i : Fin 8)
    (k : Fin 4) : bWord (f a) (f b) (f c) i k = f (bWord a b c i k) := by
  fin_cases i <;> fin_cases k <;> simp [bWord]

/-- The face-pairing elements, as words in the meridians. -/
def bPair : Fin 8 → Fin 4 → SLGauss := bWord bA bB bC

/-- The ideal vertices, as column vectors over `ℤ[i]`; `(1, 1 − i)` is the point `(1 + i)/2`. -/
def bV : Fin 8 → Fin 4 → Fin 2 → GaussianInt :=
  ![![![⟨1, 0⟩, ⟨0, 0⟩], ![⟨1, 0⟩, ⟨1, -1⟩], ![⟨0, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩]],
    ![![⟨1, 0⟩, ⟨0, 0⟩], ![⟨1, 0⟩, ⟨1, -1⟩], ![⟨1, 0⟩, ⟨1, 0⟩], ![⟨1, 1⟩, ⟨1, 0⟩]],
    ![![⟨1, 0⟩, ⟨0, 0⟩], ![⟨1, 0⟩, ⟨1, -1⟩], ![⟨1, 1⟩, ⟨1, 0⟩], ![⟨0, 1⟩, ⟨1, 0⟩]],
    ![![⟨1, 0⟩, ⟨0, 0⟩], ![⟨1, 0⟩, ⟨1, -1⟩], ![⟨0, 1⟩, ⟨1, 0⟩], ![⟨0, 0⟩, ⟨1, 0⟩]],
    ![![⟨1, 0⟩, ⟨0, 0⟩], ![⟨0, 1⟩, ⟨1, -1⟩], ![⟨-1, 1⟩, ⟨1, 0⟩], ![⟨-1, 0⟩, ⟨1, 0⟩]],
    ![![⟨1, 0⟩, ⟨0, 0⟩], ![⟨0, 1⟩, ⟨1, -1⟩], ![⟨-1, 0⟩, ⟨1, 0⟩], ![⟨0, 0⟩, ⟨1, 0⟩]],
    ![![⟨1, 0⟩, ⟨0, 0⟩], ![⟨0, 1⟩, ⟨1, -1⟩], ![⟨0, 0⟩, ⟨1, 0⟩], ![⟨0, 1⟩, ⟨1, 0⟩]],
    ![![⟨1, 0⟩, ⟨0, 0⟩], ![⟨0, 1⟩, ⟨1, -1⟩], ![⟨0, 1⟩, ⟨1, 0⟩], ![⟨-1, 1⟩, ⟨1, 0⟩]]]

/-- The unit by which a pairing carries one vertex vector to the other. -/
def bScal : Fin 8 → Fin 4 → Fin 4 → GaussianInt :=
  ![![![⟨0, 0⟩, ⟨0, -1⟩, ⟨1, 0⟩, ⟨-1, 0⟩], ![⟨0, -1⟩, ⟨0, 0⟩, ⟨0, 1⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩]],
    ![![⟨0, 0⟩, ⟨0, -1⟩, ⟨1, 0⟩, ⟨0, 1⟩], ![⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩]],
    ![![⟨0, 0⟩, ⟨0, -1⟩, ⟨1, 0⟩, ⟨-1, 0⟩], ![⟨0, 1⟩, ⟨0, 0⟩, ⟨0, 1⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩]],
    ![![⟨0, 0⟩, ⟨0, -1⟩, ⟨1, 0⟩, ⟨0, -1⟩], ![⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩]],
    ![![⟨0, 0⟩, ⟨1, 0⟩, ⟨0, 1⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩]],
    ![![⟨0, 0⟩, ⟨0, 1⟩, ⟨-1, 0⟩, ⟨1, 0⟩], ![⟨0, -1⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩]],
    ![![⟨0, 0⟩, ⟨1, 0⟩, ⟨0, -1⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩]],
    ![![⟨0, 0⟩, ⟨0, 1⟩, ⟨-1, 0⟩, ⟨1, 0⟩], ![⟨0, 1⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩]]]

/-- The cusp potential. -/
def bPsi : Fin 8 → Fin 4 → GaussianInt :=
  ![![⟨1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩], ![⟨1, 0⟩, ⟨-1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩], ![⟨1, 0⟩, ⟨-1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩]]

/-- One flag from each edge cycle. -/
def bReps : Fin 16 → Flag 8 :=
  ![(0, 0, 1), (0, 0, 2), (0, 0, 3), (0, 1, 2), (0, 1, 3), (0, 2, 1), (0, 2, 3), (0, 3, 0), (0, 3, 1), (0, 3, 2), (2, 0, 1), (2, 0, 2), (2, 1, 2), (2, 2, 1), (4, 2, 3), (4, 3, 2)]

/-- The length of each edge cycle. -/
def bPeriod : Fin 16 → ℕ := ![6, 6, 8, 6, 8, 6, 4, 8, 8, 4, 6, 6, 6, 6, 4, 4]

/-- The edge cycle of a flag and its position in the cycle. -/
def bPos : Fin 8 → Fin 4 → Fin 4 → Fin 16 × Fin 8 :=
  ![![![(0, 0), (0, 0), (1, 0), (2, 0)], ![(1, 4), (0, 0), (3, 0), (4, 0)], ![(0, 4), (5, 0), (0, 0), (6, 0)], ![(7, 0), (8, 0), (9, 0), (0, 0)]],
    ![![(0, 0), (5, 5), (8, 7), (0, 5)], ![(3, 1), (0, 0), (7, 3), (5, 1)], ![(4, 1), (2, 5), (0, 0), (6, 1)], ![(1, 5), (3, 5), (9, 3), (0, 0)]],
    ![![(0, 0), (10, 0), (11, 0), (4, 2)], ![(11, 4), (0, 0), (12, 0), (2, 6)], ![(10, 4), (13, 0), (0, 0), (6, 2)], ![(8, 6), (7, 2), (9, 2), (0, 0)]],
    ![![(0, 0), (13, 5), (7, 1), (10, 5)], ![(12, 1), (0, 0), (8, 1), (13, 1)], ![(2, 7), (4, 7), (0, 0), (6, 3)], ![(11, 5), (12, 5), (9, 1), (0, 0)]],
    ![![(0, 0), (3, 2), (1, 2), (4, 4)], ![(5, 4), (0, 0), (3, 4), (2, 4)], ![(0, 2), (5, 2), (0, 0), (14, 0)], ![(8, 4), (7, 4), (15, 0), (0, 0)]],
    ![![(0, 0), (1, 3), (7, 7), (0, 3)], ![(0, 1), (0, 0), (8, 3), (5, 3)], ![(2, 1), (4, 5), (0, 0), (14, 1)], ![(1, 1), (3, 3), (15, 3), (0, 0)]],
    ![![(0, 0), (12, 2), (11, 2), (2, 2)], ![(13, 4), (0, 0), (12, 4), (4, 6)], ![(10, 2), (13, 2), (0, 0), (14, 2)], ![(7, 6), (8, 2), (15, 2), (0, 0)]],
    ![![(0, 0), (11, 3), (8, 5), (10, 3)], ![(10, 1), (0, 0), (7, 5), (13, 3)], ![(4, 3), (2, 3), (0, 0), (14, 3)], ![(11, 1), (12, 3), (15, 1), (0, 0)]]]

/-- Dihedral angles in units of `π/4`: `2` along the axis of the octahedron, `1` at the other
edges. -/
def bWeight (x : Fin 8 × Fin 3) : ℤ := ![2, 1, 1] x.2

theorem bGluing_wellFormed : bGluing.WellFormed := by decide

theorem bGluing_cover (φ : Flag 8) (hφ : φ.2.1 ≠ φ.2.2) :
    ∃ r : Fin 16, ∃ m : Fin 8, bGluing.next^[m] (bReps r) = φ := by
  have h : ∀ i k l, k ≠ l →
      bGluing.next^[(bPos i k l).2] (bReps (bPos i k l).1) = (i, k, l) := by decide
  obtain ⟨i, k, l⟩ := φ
  exact ⟨_, _, h i k l hφ⟩

/-- **Each tetrahedron is `(∞, P₁, P₂, P₁ + i (P₂ − P₁))`**, so its shape is `i`; here
`P₁ = bV i 1 0 / (1 − i)` and the identity is multiplied by `1 − i`. -/
theorem bV_shape : ∀ i, bV i 0 0 = 1 ∧ bV i 0 1 = 0 ∧ bV i 1 1 = ⟨1, -1⟩ ∧ bV i 2 1 = 1 ∧
    bV i 3 1 = 1 ∧ bV i 2 0 * ⟨1, -1⟩ - bV i 1 0 ≠ 0 ∧
    bV i 3 0 * ⟨1, -1⟩ = bV i 1 0 + ⟨0, 1⟩ * (bV i 2 0 * ⟨1, -1⟩ - bV i 1 0) := by decide

/-- **Every pairing carries the vertices of its face to those of the partner face.** -/
theorem bFace : ∀ i k m, m ≠ k → (bPair i k).1.mulVec (bV i m) =
    bScal i k m • bV (bGluing.partner i k).1 (bGluing.perm i k m) := by
  decide +kernel

/-- **Completeness at the cusps**: `c² ψ(target) = ψ(source)`. -/
theorem bCusp : ∀ i k m, m ≠ k →
    bScal i k m ^ 2 * bPsi (bGluing.partner i k).1 (bGluing.perm i k m) = bPsi i m := by decide

theorem bPsi_sq : ∀ i m, bPsi i m ^ 2 = 1 := by decide

/-- **Paired faces carry inverse pairings.** -/
theorem bPair_partner : ∀ i k,
    bPair (bGluing.partner i k).1 (bGluing.partner i k).2 = (bPair i k)⁻¹ := by
  decide +kernel

/-- **The edge cycles close, with angle sum `8 · π/4`.** -/
theorem bCycle : ∀ r, 0 < bPeriod r ∧ bGluing.next^[bPeriod r] (bReps r) = bReps r ∧
    (∀ m : Fin 8, 0 < (m : ℕ) → (m : ℕ) < bPeriod r → bGluing.next^[m] (bReps r) ≠ bReps r) ∧
    cycleSum bGluing bWeight (bReps r) (bPeriod r) = 8 := by decide

theorem bPeriod_le : ∀ r, bPeriod r ≤ 8 := by decide

/-- **Every edge cycle has holonomy `1` in `SL(2, ℤ[i])`.** -/
theorem bHol : ∀ r, cycleHol bGluing (fun x => bPair x.1 x.2) (bReps r) (bPeriod r) = 1 := by
  decide +kernel

/-! ## §4 — the pairing group -/

/-- **The face pairings generate the image of the holonomy.** -/
theorem bPairGroup : Subgroup.closure (Set.range fun x : Fin 8 × Fin 4 => bPair x.1 x.2) =
    borromeanHolonomy.range := by
  rw [borromeanHolonomy_range]
  apply le_antisymm
  · have hA : bA ∈ Subgroup.closure (Set.range ![bA, bB, bC]) := Subgroup.subset_closure ⟨0, rfl⟩
    have hB : bB ∈ Subgroup.closure (Set.range ![bA, bB, bC]) := Subgroup.subset_closure ⟨1, rfl⟩
    have hC : bC ∈ Subgroup.closure (Set.range ![bA, bB, bC]) := Subgroup.subset_closure ⟨2, rfl⟩
    rw [Subgroup.closure_le]
    rintro _ ⟨⟨i, k⟩, rfl⟩
    fin_cases i <;> fin_cases k
    exacts [
      (mul_mem (mul_mem (inv_mem hA) hC) hA), hB, one_mem _, one_mem _,
      (inv_mem hB), hC, one_mem _, one_mem _,
      (mul_mem (mul_mem (mul_mem hC hB) (inv_mem hC)) (inv_mem hB)), (inv_mem hA), one_mem _, one_mem _,
      hA, one_mem _, one_mem _, one_mem _,
      (mul_mem (mul_mem hC (inv_mem hB)) (inv_mem hC)), (inv_mem hC), one_mem _, one_mem _,
      (mul_mem (mul_mem (inv_mem hA) (inv_mem hC)) hA), (mul_mem (mul_mem hC hB) (inv_mem hC)), one_mem _, one_mem _,
      hA, one_mem _, one_mem _, one_mem _,
      (mul_mem (mul_mem (mul_mem hB hC) (inv_mem hB)) (inv_mem hC)), (inv_mem hA), one_mem _, one_mem _]
  · rw [Subgroup.closure_le]
    rintro _ ⟨j, rfl⟩
    fin_cases j
    · exact Subgroup.subset_closure ⟨(3, 0), rfl⟩
    · exact Subgroup.subset_closure ⟨(0, 1), rfl⟩
    · exact Subgroup.subset_closure ⟨(1, 1), rfl⟩

/-- Every tetrahedron is reached from tetrahedron `0` across faces with trivial pairing. -/
theorem bReach_from_zero {H : Type*} [Group H] (a b c : H) (i : Fin 8) :
    Reach bGluing (bWord a b c) 0 i 1 := by
  have h1 : Reach bGluing (bWord a b c) 0 1 1 := Reach.step_one (i := 0) (k := 2) rfl .base
  have h2 : Reach bGluing (bWord a b c) 0 2 1 := Reach.step_one (i := 1) (k := 2) rfl h1
  have h3 : Reach bGluing (bWord a b c) 0 3 1 := Reach.step_one (i := 2) (k := 2) rfl h2
  have h6 : Reach bGluing (bWord a b c) 0 6 1 := Reach.step_one (i := 3) (k := 1) rfl h3
  have h7 : Reach bGluing (bWord a b c) 0 7 1 := Reach.step_one (i := 6) (k := 2) rfl h6
  have h4 : Reach bGluing (bWord a b c) 0 4 1 := Reach.step_one (i := 7) (k := 2) rfl h7
  have h5 : Reach bGluing (bWord a b c) 0 5 1 := Reach.step_one (i := 4) (k := 2) rfl h4
  fin_cases i
  exacts [.base, h1, h2, h3, h4, h5, h6, h7]

/-- Tetrahedron `0` is reached back from every tetrahedron across faces with trivial pairing. -/
theorem bReach_to_zero {H : Type*} [Group H] (a b c : H) (j : Fin 8) (h : H)
    (hr : Reach bGluing (bWord a b c) 0 j h) : Reach bGluing (bWord a b c) 0 0 h := by
  have t3 : Reach bGluing (bWord a b c) 0 3 h → Reach bGluing (bWord a b c) 0 0 h :=
    fun q => Reach.step_one (i := 3) (k := 2) rfl q
  have t2 : Reach bGluing (bWord a b c) 0 2 h → Reach bGluing (bWord a b c) 0 0 h :=
    fun q => t3 (Reach.step_one (i := 2) (k := 2) rfl q)
  have t6 : Reach bGluing (bWord a b c) 0 6 h → Reach bGluing (bWord a b c) 0 0 h :=
    fun q => t3 (Reach.step_one (i := 6) (k := 1) rfl q)
  have t5 : Reach bGluing (bWord a b c) 0 5 h → Reach bGluing (bWord a b c) 0 0 h :=
    fun q => t6 (Reach.step_one (i := 5) (k := 2) rfl q)
  have t4 : Reach bGluing (bWord a b c) 0 4 h → Reach bGluing (bWord a b c) 0 0 h :=
    fun q => t5 (Reach.step_one (i := 4) (k := 2) rfl q)
  fin_cases j
  exacts [hr, t2 (Reach.step_one (i := 1) (k := 2) rfl hr), t2 hr, t3 hr, t4 hr, t5 hr, t6 hr,
    t4 (Reach.step_one (i := 7) (k := 2) rfl hr)]

/-- **Every pairing is a closed-path holonomy at tetrahedron `0`.** -/
theorem bPair_mem_reach (i : Fin 8) (k : Fin 4) :
    bPair i k ∈ Subgroup.closure {h | Reach bGluing bPair 0 0 h} := by
  have hr := bReach_to_zero _ _ _ _ _ (Reach.step k (bReach_from_zero bA bB bC i))
  exact (by simpa [bPair] using Subgroup.inv_mem _ (Subgroup.subset_closure hr) :
    bWord bA bB bC i k ∈ Subgroup.closure (Reach bGluing (bWord bA bB bC) 0 0))

/-! ## §5 — over a ring containing `i` -/

section Ring

variable {R : Type*} [CommRing R] (φ : GaussianInt →+* R)

/-- Entrywise extension of scalars along `φ : ℤ[i] → R`. -/
def slMap : SLGauss →* SL(2, R) where
  toFun g := ⟨φ.mapMatrix g.1, by rw [← RingHom.map_det, g.2, map_one]⟩
  map_one' := Subtype.ext (map_one φ.mapMatrix)
  map_mul' g h := Subtype.ext (map_mul φ.mapMatrix g.1 h.1)

/-- **The holonomy of the Borromean group in `SL(2, R)`.** -/
def borromeanHolonomyOver : BorromeanGroup →* SL(2, R) :=
  (slMap φ).comp borromeanHolonomy

/-- The vertex vectors over `R`. -/
def bVOver (i : Fin 8) (m : Fin 4) (e : Fin 2) : R := φ (bV i m e)

theorem bPairGroupOver :
    Subgroup.closure (Set.range fun x : Fin 8 × Fin 4 => slMap φ (bPair x.1 x.2)) =
      (borromeanHolonomyOver φ).range := by
  rw [borromeanHolonomyOver, MonoidHom.range_comp, ← bPairGroup, MonoidHom.map_closure,
    ← Set.range_comp]
  rfl

theorem bPair_mem_reachOver (i : Fin 8) (k : Fin 4) : slMap φ (bPair i k) ∈
    Subgroup.closure {h | Reach bGluing (fun i k => slMap φ (bPair i k)) 0 0 h} := by
  have h := Subgroup.mem_map_of_mem (slMap φ) (bPair_mem_reach i k)
  rw [MonoidHom.map_closure] at h
  refine Subgroup.closure_mono ?_ h
  rintro _ ⟨g, hg, rfl⟩
  exact Reach.map (slMap φ) hg

theorem bFaceOver (i : Fin 8) (k m : Fin 4) (hm : m ≠ k) :
    (slMap φ (bPair i k)).1.mulVec (bVOver φ i m) =
      φ (bScal i k m) • bVOver φ (bGluing.partner i k).1 (bGluing.perm i k m) := by
  funext e
  have h := congrArg φ (congrFun (bFace i k m hm) e)
  rw [RingHom.map_mulVec] at h
  rw [Pi.smul_apply, smul_eq_mul, map_mul] at h
  exact h

theorem bCuspOver (i : Fin 8) (k m : Fin 4) (hm : m ≠ k) :
    φ (bScal i k m) ^ 2 * φ (bPsi (bGluing.partner i k).1 (bGluing.perm i k m)) =
      φ (bPsi i m) := by
  rw [← map_pow, ← map_mul, bCusp i k m hm]

end Ring

end QOU.Core.BorromeanGluing
