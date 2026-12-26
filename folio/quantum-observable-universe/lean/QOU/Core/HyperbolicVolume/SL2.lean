import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# `SL₂` over a commutative ring, as four entries

`Mat2 R` is a `2 × 2` array of entries `e00 e01 e10 e11` of a commutative ring `R`, with the
product `(g h)ᵢₖ = Σⱼ gᵢⱼ hⱼₖ` and the determinant `detE g = e00 e11 − e01 e10`, which is
multiplicative. `SLtwo R` is the group of arrays with `detE = 1`, the inverse being the adjugate.
No matrix library and no module structure is used: every identity is a ring identity in the
entries.

The generators are `Tm b = [[1, b], [0, 1]]`, `DmU u = [[u, 0], [0, u⁻¹]]` for a unit `u` and
`Jm = [[0, −1], [1, 0]]`. Every element with `e10 = 0` is `DmU e00 · Tm (e01 e11)`, and every
element whose `e10` is a unit `u` is `Tm (e00 u⁻¹) · Jm · DmU u · Tm (e11 u⁻¹)`
(`factorU_upper`, `factorU_lower`). Over `ℂ` this is every element (`factor_upper`,
`factor_lower`); `SL2` is `SLtwo ℂ`.
-/

namespace QOU.HyperbolicVolume

/-- A `2 × 2` array of entries. -/
@[ext]
structure Mat2 (R : Type*) where
  e00 : R
  e01 : R
  e10 : R
  e11 : R

export Mat2 (e00 e01 e10 e11)

section Entries

variable {R : Type*}

/-- The array with entries `a b; c d`. -/
def ofE (a b c d : R) : Mat2 R := ⟨a, b, c, d⟩

@[simp] theorem e00_ofE (a b c d : R) : e00 (ofE a b c d) = a := rfl
@[simp] theorem e01_ofE (a b c d : R) : e01 (ofE a b c d) = b := rfl
@[simp] theorem e10_ofE (a b c d : R) : e10 (ofE a b c d) = c := rfl
@[simp] theorem e11_ofE (a b c d : R) : e11 (ofE a b c d) = d := rfl

end Entries


section Ring

variable {R : Type*} [CommRing R]

instance : Mul (Mat2 R) :=
  ⟨fun g h => ⟨g.e00 * h.e00 + g.e01 * h.e10, g.e00 * h.e01 + g.e01 * h.e11,
    g.e10 * h.e00 + g.e11 * h.e10, g.e10 * h.e01 + g.e11 * h.e11⟩⟩

instance : One (Mat2 R) := ⟨⟨1, 0, 0, 1⟩⟩

variable (g h : Mat2 R)

theorem e00_mul : e00 (g * h) = e00 g * e00 h + e01 g * e10 h := rfl
theorem e01_mul : e01 (g * h) = e00 g * e01 h + e01 g * e11 h := rfl
theorem e10_mul : e10 (g * h) = e10 g * e00 h + e11 g * e10 h := rfl
theorem e11_mul : e11 (g * h) = e10 g * e01 h + e11 g * e11 h := rfl

@[simp] theorem e00_one : e00 (1 : Mat2 R) = 1 := rfl
@[simp] theorem e01_one : e01 (1 : Mat2 R) = 0 := rfl
@[simp] theorem e10_one : e10 (1 : Mat2 R) = 0 := rfl
@[simp] theorem e11_one : e11 (1 : Mat2 R) = 1 := rfl

instance : Monoid (Mat2 R) where
  mul_assoc g h k := by ext <;> simp only [e00_mul, e01_mul, e10_mul, e11_mul] <;> ring
  one_mul g := by ext <;> simp [e00_mul, e01_mul, e10_mul, e11_mul]
  mul_one g := by ext <;> simp [e00_mul, e01_mul, e10_mul, e11_mul]

/-- The determinant, `e00 e11 − e01 e10`. -/
def detE : R := e00 g * e11 g - e01 g * e10 g

theorem detE_mul : detE (g * h) = detE g * detE h := by
  simp only [detE, e00_mul, e01_mul, e10_mul, e11_mul]; ring

theorem detE_one : detE (1 : Mat2 R) = 1 := by simp [detE]

/-- The adjugate. -/
def adj : Mat2 R := ⟨e11 g, -e01 g, -e10 g, e00 g⟩

theorem mul_adj : g * adj g = ⟨detE g, 0, 0, detE g⟩ := by
  ext <;> simp only [adj, detE, e00_mul, e01_mul, e10_mul, e11_mul] <;> ring

theorem adj_mul : adj g * g = ⟨detE g, 0, 0, detE g⟩ := by
  ext <;> simp only [adj, detE, e00_mul, e01_mul, e10_mul, e11_mul] <;> ring

theorem detE_adj : detE (adj g) = detE g := by simp only [adj, detE]; ring

end Ring

/-- **`SL₂(R)`**: the arrays of determinant one. -/
def SLtwo (R : Type*) [CommRing R] := {g : Mat2 R // detE g = 1}

namespace SLtwo

variable {R : Type*} [CommRing R]

instance : Group (SLtwo R) where
  mul g h := ⟨g.1 * h.1, by rw [detE_mul, g.2, h.2, one_mul]⟩
  one := ⟨1, detE_one⟩
  inv g := ⟨adj g.1, by rw [detE_adj, g.2]⟩
  mul_assoc g h k := Subtype.ext (mul_assoc g.1 h.1 k.1)
  one_mul g := Subtype.ext (one_mul g.1)
  mul_one g := Subtype.ext (mul_one g.1)
  inv_mul_cancel g := Subtype.ext (by
    change adj g.1 * g.1 = 1
    rw [adj_mul, g.2]; rfl)

end SLtwo

section SL

variable {R : Type*} [CommRing R]

/-- The array of an element of `SL₂`. -/
def ent (g : SLtwo R) : Mat2 R := g.1

theorem ent_mul (g h : SLtwo R) : ent (g * h) = ent g * ent h := rfl
theorem ent_one : ent (1 : SLtwo R) = 1 := rfl
theorem ent_inv_mul (g : SLtwo R) : ent g⁻¹ * ent g = 1 := by
  rw [← ent_mul, inv_mul_cancel, ent_one]
theorem detE_ent (g : SLtwo R) : detE (ent g) = 1 := g.2
theorem ent_inv (g : SLtwo R) : ent g⁻¹ = adj (ent g) := rfl

theorem det_SL (g : SLtwo R) : e00 (ent g) * e11 (ent g) - e01 (ent g) * e10 (ent g) = 1 :=
  detE_ent g

theorem SL_ext {g h : SLtwo R} (h00 : e00 (ent g) = e00 (ent h)) (h01 : e01 (ent g) = e01 (ent h))
    (h10 : e10 (ent g) = e10 (ent h)) (h11 : e11 (ent g) = e11 (ent h)) : g = h :=
  Subtype.ext (Mat2.ext h00 h01 h10 h11)

/-- The element of `SL₂` with entries `a b; c d`, `a d − b c = 1`. -/
def mkSL (a b c d : R) (h : a * d - b * c = 1) : SLtwo R := ⟨ofE a b c d, h⟩

theorem ent_mkSL (a b c d : R) (h : a * d - b * c = 1) : ent (mkSL a b c d h) = ofE a b c d :=
  rfl

/-! ### The generators -/

/-- `z ↦ z + b`. -/
def Tm (b : R) : SLtwo R := mkSL 1 b 0 1 (by ring)

/-- `z ↦ u² z`, for a unit `u`. -/
def DmU (u : Rˣ) : SLtwo R := mkSL (u : R) 0 0 (↑u⁻¹ : R) (by rw [Units.mul_inv]; ring)

/-- `z ↦ −1/z`. -/
def Jm : SLtwo R := mkSL 0 (-1) 1 0 (by ring)

/-- An element with `e10 = 0` is `DmU e00 · Tm (e01 e11)`. -/
theorem factorU_upper (g : SLtwo R) (u : Rˣ) (hγ : e10 (ent g) = 0) (hu : (u : R) = e00 (ent g)) :
    g = DmU u * Tm (e01 (ent g) * e11 (ent g)) := by
  have hdet := det_SL g
  rw [hγ, mul_zero, sub_zero, ← hu] at hdet
  have hδ : e11 (ent g) = (↑u⁻¹ : R) := by
    rw [← one_mul (e11 (ent g)), ← Units.inv_mul u, mul_assoc, hdet, mul_one]
  refine SL_ext ?_ ?_ ?_ ?_ <;>
    simp only [ent_mul, DmU, Tm, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul, e00_ofE, e01_ofE,
      e10_ofE, e11_ofE, hγ, hδ, ← hu]
  · ring
  · linear_combination (-(e01 (ent g))) * Units.mul_inv u
  · ring
  · ring

/-- An element whose `e10` is a unit `u` is `Tm (e00 u⁻¹) · Jm · DmU u · Tm (e11 u⁻¹)`. -/
theorem factorU_lower (g : SLtwo R) (u : Rˣ) (hu : (u : R) = e10 (ent g)) :
    g = Tm (e00 (ent g) * ↑u⁻¹) * (Jm * (DmU u * Tm (e11 (ent g) * ↑u⁻¹))) := by
  have hdet := det_SL g
  have hi : (u : R) * ↑u⁻¹ = 1 := Units.mul_inv u
  refine SL_ext ?_ ?_ ?_ ?_ <;>
    simp only [ent_mul, DmU, Tm, Jm, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul, e00_ofE,
      e01_ofE, e10_ofE, e11_ofE, ← hu]
  · linear_combination (-(e00 (ent g))) * hi
  · rw [← hu] at hdet
    linear_combination (-(e00 (ent g) * e11 (ent g) * ↑u⁻¹ + e01 (ent g))) * hi - ↑u⁻¹ * hdet
  · ring
  · linear_combination (-(e11 (ent g))) * hi

end SL

/-! ### Over `ℂ` -/

/-- `SL₂(ℂ)`. -/
abbrev SL2 := SLtwo ℂ

/-- `z ↦ λ² z`. -/
noncomputable def Dm (l : ℂ) (hl : l ≠ 0) : SL2 := DmU (Units.mk0 l hl)

theorem ent_Dm (l : ℂ) (hl : l ≠ 0) : ent (Dm l hl) = ofE l 0 0 l⁻¹ := rfl

theorem factor_upper (g : SL2) (hγ : e10 (ent g) = 0) (hα : e00 (ent g) ≠ 0) :
    g = Dm (e00 (ent g)) hα * Tm (e01 (ent g) * (e00 (ent g))⁻¹) := by
  have hdet := det_SL g
  rw [hγ, mul_zero, sub_zero] at hdet
  have hδ : e11 (ent g) = (e00 (ent g))⁻¹ := eq_inv_of_mul_eq_one_right hdet
  have := factorU_upper g (Units.mk0 _ hα) hγ rfl
  rwa [hδ] at this

theorem factor_lower (g : SL2) (hγ : e10 (ent g) ≠ 0) :
    g = Tm (e00 (ent g) * (e10 (ent g))⁻¹) *
      (Jm * (Dm (e10 (ent g)) hγ * Tm (e11 (ent g) * (e10 (ent g))⁻¹))) :=
  factorU_lower g (Units.mk0 _ hγ) rfl

end QOU.HyperbolicVolume
