import Mathlib.Algebra.Group.Units.Hom
import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Algebra.Group.Basic

/-!
# Stage `T2`: gradings are the points of a diagonalizable group scheme; a twist is a torsor under them

Ring-first, no `Module`, no `Matrix`, no `[Field]`, no `sorry`, no axioms.

Let `L` be a commutative monoid of labels (simple objects up to fusion) and `R` a commutative ring.
A **grading** with values in `R` is a monoid homomorphism `L →* Rˣ`; these are exactly the
`R`-points of the diagonalizable group scheme `D(L) = Spec R[L]` (`GradingPoint`).  Points are
functorial in `R` (`GradingPoint.map`), which is all the scheme structure the statement needs.

A **twist** for a monodromy datum `M : L → L → Rˣ` is `θ : L → Rˣ` with
`θ (x * y) = θ x * θ y * M x y` (balancing, `IsTwist`).  Two twists for the same `M` differ by a
grading (`ratio`), and a twist times a grading is a twist (`mulGrading`): the twists form a
torsor under the gradings (`twist_torsor`).  Nothing here picks a point of the torsor.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2DiagonalizableGrading

section Gradings

variable (L : Type*) [CommMonoid L] (R : Type*) [CommRing R]

/-- An `R`-point of the diagonalizable group scheme of `L`: a monoid hom `L →* Rˣ`. -/
abbrev GradingPoint : Type _ := L →* Rˣ

variable {L R}

/-- Gradings form a commutative group under pointwise product (the group of `R`-points). -/
example : CommGroup (GradingPoint L R) := inferInstance

/-- Base change: a ring hom `R →+* S` carries `R`-points to `S`-points. -/
def GradingPoint.map {S : Type*} [CommRing S] (f : R →+* S) (g : GradingPoint L R) :
    GradingPoint L S :=
  (Units.map (f : R →* S)).comp g

theorem GradingPoint.map_id (g : GradingPoint L R) :
    GradingPoint.map (RingHom.id R) g = g := by
  ext x; simp [GradingPoint.map]

theorem GradingPoint.map_comp {S T : Type*} [CommRing S] [CommRing T]
    (f : R →+* S) (h : S →+* T) (g : GradingPoint L R) :
    GradingPoint.map h (GradingPoint.map f g) = GradingPoint.map (h.comp f) g := by
  ext x; simp [GradingPoint.map]

theorem GradingPoint.map_mul {S : Type*} [CommRing S] (f : R →+* S) (g g' : GradingPoint L R) :
    GradingPoint.map f (g * g') = GradingPoint.map f g * GradingPoint.map f g' := by
  ext x; simp [GradingPoint.map]

end Gradings

section Twists

variable {L : Type*} [CommMonoid L] {R : Type*} [CommRing R]

/-- Balancing: `θ` is a twist for the monodromy `M`. -/
def IsTwist (M : L → L → Rˣ) (θ : L → Rˣ) : Prop :=
  ∀ x y, θ (x * y) = θ x * θ y * M x y

/-- `θ 1 * M 1 1 = 1` for any twist. -/
theorem twist_one {M : L → L → Rˣ} {θ : L → Rˣ} (h : IsTwist M θ) : θ 1 * M 1 1 = 1 := by
  have h1 := h 1 1
  rw [mul_one] at h1
  apply mul_left_cancel (a := θ 1)
  calc θ 1 * (θ 1 * M 1 1) = θ 1 * θ 1 * M 1 1 := by rw [mul_assoc]
    _ = θ 1 := h1.symm
    _ = θ 1 * 1 := (mul_one _).symm

/-- Ratio of two twists for the same monodromy is a grading. -/
def ratio {M : L → L → Rˣ} {θ θ' : L → Rˣ} (h : IsTwist M θ) (h' : IsTwist M θ') :
    GradingPoint L R where
  toFun x := θ' x * (θ x)⁻¹
  map_one' := by
    show θ' 1 * (θ 1)⁻¹ = 1
    rw [eq_inv_of_mul_eq_one_left (twist_one h), eq_inv_of_mul_eq_one_left (twist_one h')]
    simp
  map_mul' x y := by
    show θ' (x * y) * (θ (x * y))⁻¹ = (θ' x * (θ x)⁻¹) * (θ' y * (θ y)⁻¹)
    rw [h x y, h' x y, mul_inv_rev, mul_inv_rev]
    calc θ' x * θ' y * M x y * ((M x y)⁻¹ * ((θ y)⁻¹ * (θ x)⁻¹))
        = θ' x * θ' y * ((θ y)⁻¹ * (θ x)⁻¹) := by
          rw [mul_assoc (θ' x * θ' y), mul_inv_cancel_left]
      _ = (θ' x * (θ x)⁻¹) * (θ' y * (θ y)⁻¹) := by
          simp only [mul_assoc, mul_comm, mul_left_comm]

/-- A twist times a grading is a twist for the same monodromy. -/
theorem mulGrading {M : L → L → Rˣ} {θ : L → Rˣ} (h : IsTwist M θ) (g : GradingPoint L R) :
    IsTwist M (fun x => θ x * g x) := by
  intro x y
  simp only [map_mul]
  rw [h x y]
  simp only [mul_assoc, mul_comm, mul_left_comm]

/-- **The torsor statement.**  Given a twist `θ`, every twist `θ'` is `θ` times a unique grading:
`θ' = θ · ratio`, and `θ · g` is a twist for every grading `g`. -/
theorem twist_torsor {M : L → L → Rˣ} {θ θ' : L → Rˣ} (h : IsTwist M θ) (h' : IsTwist M θ') :
    (∀ x, θ' x = θ x * ratio h h' x) ∧ (∀ g : GradingPoint L R, IsTwist M (fun x => θ x * g x)) := by
  refine ⟨fun x => ?_, fun g => mulGrading h g⟩
  show θ' x = θ x * (θ' x * (θ x)⁻¹)
  rw [mul_comm (θ' x) ((θ x)⁻¹), mul_inv_cancel_left]


/-- Monodromy of a twist `θ` on the pair `(x, y)`: `θ(xy) / (θ x · θ y)`. -/
def mono (θ : L → Rˣ) (x y : L) : Rˣ := θ (x * y) * (θ x * θ y)⁻¹

/-- A twist for `M` has monodromy `M`. -/
theorem mono_eq {M : L → L → Rˣ} {θ : L → Rˣ} (h : IsTwist M θ) (x y : L) : mono θ x y = M x y := by
  unfold mono
  rw [h x y]
  simp only [mul_assoc, mul_comm, mul_left_comm, mul_inv_cancel_left]
  simp

/-- **Stabiliser.**  Gradings fix the monodromy: `mono (θ · g) = mono θ`.  So the double braiding
(a function of the monodromy) is invariant under the diagonalizable grading group, and the grading
only moves the twist's point in its torsor. -/
theorem mono_mulGrading (θ : L → Rˣ) (g : GradingPoint L R) (x y : L) :
    mono (fun z => θ z * g z) x y = mono θ x y := by
  unfold mono
  simp only [map_mul]
  simp only [mul_inv_rev, mul_assoc, mul_comm, mul_left_comm, mul_inv_cancel_left]
  simp

end Twists

end QOU.PreTranscription.T2DiagonalizableGrading
