/-
  Photon base: where the colour weights of the photon live.

  Owner ruling 2026-12-07 (option A, thread "Pin down the photon's coefficient ring"):
  the colour weights of `def:photon` lie in a commutative ring `R` with a chosen unit
  `q`, and the tower of quotient levels is taken in `t = q − 1`.

  * `Base R`: a commutative ring with a chosen unit `q`; `Base.h = q − q⁻¹`.
  * `photon_algHom`: an `R`-algebra map sends a photon to the photon of the images.
  * `photon_baseChange`: a photon over `R` is the photon over any `R`-algebra `S`
    with the pushed-forward weights (so every other coefficient ring is a base change).
  * `Univ = ℤ[q, q⁻¹][φ₀, φ₁, φ₀₁]` with `Colour.univ`; `Colour.univ_specialise`: any
    colour weights are the image of the universal ones.
  * `towerBase A`: the base `A⟦t⟧` with `q = 1 + t`; `Level A k = A⟦t⟧ ⧸ (t^(k+1))`;
    `towerBase_q_level`: at every level `q` reduces to `1 + t`.

  Any commutative `R`, no order, no numerics.

  -- Ref: [leitner2026] brings-surface, def:photon
-/
import QOU.StandardModel.Photon
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.RingTheory.Ideal.Quotient.Defs

namespace QOU.Photon

/-- A photon base: a commutative ring with a chosen unit `q`. -/
structure Base (R : Type*) [CommRing R] where
  q : Rˣ

namespace Base
variable {R : Type*} [CommRing R]
/-- `h = q − q⁻¹`. -/
def h (B : Base R) : R := (B.q : R) - ((B.q⁻¹ : Rˣ) : R)
end Base

/-- Colour weights push forward along a ring map. -/
def Colour.map {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (c : Colour R) :
    Colour S := ⟨f c.phi0, f c.phi1, f c.phi01⟩

/-- An `R`-algebra map sends a photon to the photon of the images. -/
theorem photon_algHom {R A B : Type*} [CommRing R] [Ring A] [Ring B] [Algebra R A]
    [Algebra R B] (F : A →ₐ[R] B) (σ₀ : A) (σ₁ : Aˣ) (c : Colour R) :
    F (photon σ₀ σ₁ c) = photon (F σ₀) (Units.map F.toMonoidHom σ₁) c := by
  simp [photon, vertex, map_add, map_smul, map_mul, map_one]

/-- **Base change.** A photon over `R` is the photon over an `R`-algebra `S` with the
pushed-forward weights. -/
theorem photon_baseChange {R S A : Type*} [CommRing R] [CommRing S] [Ring A] [Algebra R S]
    [Algebra S A] [Algebra R A] [IsScalarTower R S A] (σ₀ : A) (σ₁ : Aˣ) (c : Colour R) :
    photon σ₀ σ₁ c = photon σ₀ σ₁ (c.map (algebraMap R S)) := by
  simp [photon, Colour.map, algebraMap_smul]

/-- The universal photon base `Λ = ℤ[q, q⁻¹][φ₀, φ₁, φ₀₁]`. -/
abbrev Univ := MvPolynomial (Fin 3) (LaurentPolynomial ℤ)

/-- The universal colour weights: the three variables. -/
noncomputable def Colour.univ : Colour Univ :=
  ⟨MvPolynomial.X 0, MvPolynomial.X 1, MvPolynomial.X 2⟩

/-- Any colour weights are a specialisation of the universal ones. -/
theorem Colour.univ_specialise {R : Type*} [CommRing R] (f : LaurentPolynomial ℤ →+* R)
    (c : Colour R) :
    Colour.univ.map (MvPolynomial.eval₂Hom f ![c.phi0, c.phi1, c.phi01]) = c := by
  cases c; simp [Colour.map, Colour.univ]

/-- The tower base `A⟦t⟧` with `q = 1 + t`. -/
noncomputable def towerBase (A : Type*) [CommRing A] : Base (PowerSeries A) where
  q := (PowerSeries.isUnit_iff_constantCoeff (φ := (1 + PowerSeries.X : PowerSeries A))).mpr
      (by simp) |>.unit

theorem towerBase_q (A : Type*) [CommRing A] :
    ((towerBase A).q : PowerSeries A) = 1 + PowerSeries.X := rfl

/-- Level `k` of the tower: reduction mod `t^(k+1)`. -/
abbrev Level (A : Type*) [CommRing A] (k : ℕ) :=
  PowerSeries A ⧸ Ideal.span {(PowerSeries.X : PowerSeries A) ^ (k + 1)}

/-- At every level `q` reduces to `1 + t`. -/
theorem towerBase_q_level (A : Type*) [CommRing A] (k : ℕ) :
    (Ideal.Quotient.mk _ ((towerBase A).q : PowerSeries A) : Level A k) =
      1 + Ideal.Quotient.mk _ PowerSeries.X := by
  rw [towerBase_q, map_add, map_one]

end QOU.Photon
