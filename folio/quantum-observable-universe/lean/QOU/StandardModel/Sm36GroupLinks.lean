/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.Sm36YangMillsU1
import Mathlib.Algebra.Group.TypeTags.Basic
import Mathlib.GroupTheory.GroupAction.Defs
import Mathlib.Tactic.Group

/-!
# SM-36 rows 1-3 and 11-20: group-valued links, gauge covariance and the covariant hopping term

Links `g : V → V → G` in a group `G` (any group; `U(1)`, `SU(2)`, `SU(3)` are instances). The
holonomy of an oriented triangle is `hol g x y z = g x y * g y z * (g x z)⁻¹`; a gauge
transformation by `u : V → G` sends a link to `u x * g x y * (u y)⁻¹`.

Proved, for an arbitrary group:
* the holonomy transforms by conjugation, `hol g' x y z = u x * hol g x y z * (u x)⁻¹`, so flatness
  is gauge invariant and the action of any conjugation-invariant function `c` of the holonomy is
  gauge invariant (this is the covariance that `Sm36YangMillsNonAbelian` lacked);
* for `G = Multiplicative R` the holonomy is the abelian curvature `F` of row 1;
* for a matter field `ψ : V → M` with `G` acting on `M` and an invariant pairing `B`, the hopping term
  `B (ψ x) (g x y • ψ y)` is gauge invariant (the structure of the gauge-current coupling of
  rows 11-20; no claim about which `(k, p, r)` incidences occur).

`0 sorry`, no axiom, no `Matrix`, no measured value.
-/

set_option autoImplicit false

namespace QOU.StandardModel.Sm36GroupLinks

open QOU.StandardModel.Sm36YangMillsU1

variable {V G R : Type*} [Group G]

/-- Holonomy of an oriented triangle. -/
def hol (g : V → V → G) (x y z : V) : G := g x y * g y z * (g x z)⁻¹

/-- Gauge transformation of the links by `u`. -/
def gauge (u : V → G) (g : V → V → G) (x y : V) : G := u x * g x y * (u y)⁻¹

theorem hol_gauge (u : V → G) (g : V → V → G) (x y z : V) :
    hol (gauge u g) x y z = u x * hol g x y z * (u x)⁻¹ := by
  simp only [hol, gauge, mul_inv_rev, inv_inv]
  group

/-- Flatness is gauge invariant. -/
theorem hol_gauge_eq_one_iff (u : V → G) (g : V → V → G) (x y z : V) :
    hol (gauge u g) x y z = 1 ↔ hol g x y z = 1 := by
  rw [hol_gauge]
  constructor
  · intro h
    have := congrArg (fun a => (u x)⁻¹ * a * u x) h
    simp only [mul_one] at this
    have e : (u x)⁻¹ * (u x * hol g x y z * (u x)⁻¹) * u x = hol g x y z := by group
    rw [e] at this
    simpa using this
  · intro h; simp [h]

/-- The action of a class function `c` of the holonomy, over a finite set of triangles. -/
def action [DecidableEq V] [CommRing R] (c : G → R) (T : Finset (V × V × V)) (g : V → V → G) : R :=
  ∑ t ∈ T, c (hol g t.1 t.2.1 t.2.2)

/-- Gauge invariance of the action for a conjugation-invariant `c`. -/
theorem action_gauge [DecidableEq V] [CommRing R] (c : G → R)
    (hc : ∀ a h : G, c (a * h * a⁻¹) = c h) (T : Finset (V × V × V))
    (u : V → G) (g : V → V → G) :
    action c T (gauge u g) = action c T g := by
  unfold action
  exact Finset.sum_congr rfl fun t _ => by rw [hol_gauge, hc]

/-- Row 1 is the abelian sector: for `G = Multiplicative R` the holonomy is the curvature `F`. -/
theorem hol_multiplicative [CommRing R] (A : V → V → R) (x y z : V) :
    hol (G := Multiplicative R) (fun a b => Multiplicative.ofAdd (A a b)) x y z
      = Multiplicative.ofAdd (F A x y z) := by
  simp only [hol, F]
  apply Multiplicative.toAdd.injective
  simp only [toAdd_mul, toAdd_inv, toAdd_ofAdd]
  ring

/-! ## Covariant hopping term (the gauge-current coupling) -/

variable {M : Type*} [MulAction G M]

/-- Hopping term of a matter field `ψ` along a link, with a pairing `B`. -/
def hop [CommRing R] (B : M → M → R) (g : V → V → G) (ψ : V → M) (x y : V) : R :=
  B (ψ x) (g x y • ψ y)

/-- Gauge covariance of the matter field: `ψ ↦ u • ψ`. -/
def gaugeField (u : V → G) (ψ : V → M) (x : V) : M := u x • ψ x

/-- The hopping term is gauge invariant when the pairing is invariant under `G`. -/
theorem hop_gauge [CommRing R] (B : M → M → R) (hB : ∀ (a : G) (m n : M), B (a • m) (a • n) = B m n)
    (u : V → G) (g : V → V → G) (ψ : V → M) (x y : V) :
    hop B (gauge u g) (gaugeField u ψ) x y = hop B g ψ x y := by
  simp only [hop, gaugeField, gauge]
  have : (u x * g x y * (u y)⁻¹) • (u y • ψ y) = u x • (g x y • ψ y) := by
    rw [smul_smul, smul_smul]; simp [mul_assoc]
  rw [this, hB]

end QOU.StandardModel.Sm36GroupLinks
