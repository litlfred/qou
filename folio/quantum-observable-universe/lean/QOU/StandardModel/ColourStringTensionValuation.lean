import Mathlib.Algebra.Polynomial.Degree.TrailingDegree
import QOU.StandardModel.ColourScreeningTriality

set_option autoImplicit false

/-!
# String tension as a `u`-adic valuation (S6, epic `qou-f2xg`)

The string tension is usually written `σ = −log(c)/a²`. That needs a logarithm and a length. This
file gives a ring-first replacement. Work in `R[u]`, where `u` is the plaquette weight. The
**string tension** of a family of Wilson loops is then the exact number of `u`-adic orders that
the cleared Creutz combination gains per plaquette. It is an integer and needs no logarithm.

The input is the strong-coupling surface sum
`W(Rt, Rx) = ∑_{S ∂= rectangle} d · u^{|S|}` from
`QOU.StandardModel.ColourScreeningTriality.strongCouplingSum`.

## Main results

* `natTrailingDegree_strongCouplingSum`: if every bounding surface has area at least `Amin` and
  `d · #(minimal surfaces) ≠ 0`, then the `u`-adic order of `W` is exactly `Amin`.
* `PlanarMinimalSurfaces`: the geometric input for an `Rt × Rx` rectangle, recorded as a structure.
  It says every bounding surface has area at least `Rt · Rx` and exactly one attains it. Its
  non-vacuity instance is the flat disc (`flatDisc`). For the hypercubic lattice in 3D and 4D it is
  the projection argument (Wilson, Phys. Rev. D 10 (1974) 2445; Drouffe–Zuber, Phys. Rep. 102 (1983) 1), which is **not** formalised here.
* `order_eq_area`: under that input and `d ≠ 0`, `ord_u W(Rt, Rx) = Rt · Rx` (the unique minimal
  surface makes the leading coefficient exactly `d`).
* `uadic_string_tension_eq_one`: the cleared Creutz combination of orders
  `ord W(n+1,n+1) + ord W(n,n) = 1 + ord W(n+1,n) + ord W(n,n+1)`. The string tension is exactly one
  order of `u` per plaquette, in every dimension where the planar input holds.
* `uadic_string_tension_twist`: with the twist weight `u = s^k` (`k = twistExp3`), one plaquette
  costs `k` orders of `s`. So the fundamental costs `8` and the adjoint `18` (Casimir ratio `9/4`).

## Tier and hypotheses

Tier *standard*: the leading strong-coupling string tension. The colour category is still the
named hypothesis (colour `W`, `Λ³W ≅ 𝟙`). No measured values are used, and no logarithm. A physical
string tension in MeV/fm needs a length scale and remains `PhysicalStringTensionScalePremise`
(zero-instance). Higher strong-coupling orders and roughening are not addressed.
-/

namespace QOU.StandardModel.ColourStringTensionValuation

open Polynomial Finset
open QOU.StandardModel.ColourScreeningTriality (strongCouplingSum strongCoupling_leading_term)

variable {R σ : Type*} [CommRing R]

/-- **Exact `u`-adic order of the surface sum.** -/
theorem natTrailingDegree_strongCouplingSum (surf : Finset σ) (area : σ → ℕ) (d : R) (Amin : ℕ)
    (hmin : ∀ S ∈ surf, Amin ≤ area S)
    (hlead : d * ((surf.filter fun S => area S = Amin).card : R) ≠ 0) :
    (strongCouplingSum surf area d).natTrailingDegree = Amin := by
  obtain ⟨hdvd, hcoeff⟩ := strongCoupling_leading_term surf area d Amin hmin
  have hne : (strongCouplingSum surf area d).coeff Amin ≠ 0 := by rw [hcoeff]; exact hlead
  have hp : strongCouplingSum surf area d ≠ 0 := fun h => hne (by rw [h, coeff_zero])
  refine le_antisymm (natTrailingDegree_le_of_ne_zero hne) ?_
  refine le_natTrailingDegree hp fun m hm => ?_
  obtain ⟨g, hg⟩ := hdvd
  rw [hg, coeff_X_pow_mul', if_neg (not_le.mpr hm)]

/-- **Planar minimal surfaces.** For each rectangle `Rt × Rx`: a finite set of bounding surfaces
with areas, every one of area at least `Rt * Rx`, and exactly one of area `Rt * Rx`. -/
structure PlanarMinimalSurfaces (σ : Type*) where
  /-- The bounding surfaces of the `Rt × Rx` rectangle (truncated at any finite order). -/
  surf : ℕ → ℕ → Finset σ
  /-- The area (number of plaquettes) of a surface. -/
  area : σ → ℕ
  /-- No surface is smaller than the flat one. -/
  area_ge : ∀ Rt Rx, ∀ S ∈ surf Rt Rx, Rt * Rx ≤ area S
  /-- The flat surface is the unique minimal one. -/
  unique_min : ∀ Rt Rx, ((surf Rt Rx).filter fun S => area S = Rt * Rx).card = 1

/-- Non-vacuity: in two dimensions the flat disc is the only bounding surface. -/
def flatDisc : PlanarMinimalSurfaces (ℕ × ℕ) where
  surf Rt Rx := {(Rt, Rx)}
  area S := S.1 * S.2
  area_ge Rt Rx S hS := by rw [Finset.mem_singleton] at hS; subst hS; exact le_rfl
  unique_min Rt Rx := by
    rw [Finset.filter_singleton, if_pos rfl, Finset.card_singleton]

/-- The Wilson loop of the `Rt × Rx` rectangle as a polynomial in the plaquette weight `u`. -/
noncomputable def wilsonPoly (P : PlanarMinimalSurfaces σ) (d : R) (Rt Rx : ℕ) : R[X] :=
  strongCouplingSum (P.surf Rt Rx) P.area d

/-- **Area law as an order.** `ord_u W(Rt, Rx) = Rt * Rx` whenever `d ≠ 0`. -/
theorem order_eq_area (P : PlanarMinimalSurfaces σ) (d : R) (hd : d ≠ 0) (Rt Rx : ℕ) :
    (wilsonPoly P d Rt Rx).natTrailingDegree = Rt * Rx := by
  refine natTrailingDegree_strongCouplingSum _ _ d _ (P.area_ge Rt Rx) ?_
  rw [P.unique_min Rt Rx, Nat.cast_one, mul_one]
  exact hd

/-- **The `u`-adic string tension is exactly one.** The cleared Creutz combination of orders
gains exactly one order of `u` per plaquette. -/
theorem uadic_string_tension_eq_one (P : PlanarMinimalSurfaces σ) (d : R) (hd : d ≠ 0) (n : ℕ) :
    (wilsonPoly P d (n + 1) (n + 1)).natTrailingDegree + (wilsonPoly P d n n).natTrailingDegree =
      1 + ((wilsonPoly P d (n + 1) n).natTrailingDegree +
        (wilsonPoly P d n (n + 1)).natTrailingDegree) := by
  simp only [order_eq_area P d hd]
  ring

/-- **Twist weight.** Substituting `u = s^k` multiplies every order by `k`. So one plaquette costs
`k` orders of `s`: `8` for the fundamental and `18` for the adjoint. -/
theorem uadic_string_tension_twist (P : PlanarMinimalSurfaces σ) (d : R) (hd : d ≠ 0) (k n : ℕ) :
    k * (wilsonPoly P d (n + 1) (n + 1)).natTrailingDegree +
        k * (wilsonPoly P d n n).natTrailingDegree =
      k + (k * (wilsonPoly P d (n + 1) n).natTrailingDegree +
        k * (wilsonPoly P d n (n + 1)).natTrailingDegree) := by
  rw [← mul_add, ← mul_add, uadic_string_tension_eq_one P d hd n]
  ring

/-- Casimir scaling in valuation form: the fundamental and adjoint string tensions, in orders of
`s` per plaquette, are `twistExp3 1 0 = 8` and `twistExp3 1 1 = 18`. -/
theorem uadic_tension_fund_adj :
    QOU.StandardModel.ColourWilsonLoopAreaLaw.twistExp3 1 0 = 8 ∧
      QOU.StandardModel.ColourWilsonLoopAreaLaw.twistExp3 1 1 = 18 :=
  ⟨rfl, rfl⟩

end QOU.StandardModel.ColourStringTensionValuation
