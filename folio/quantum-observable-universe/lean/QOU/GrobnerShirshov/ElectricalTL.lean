import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Module

/-!
# The Lam–Pylyavskyy star–triangle relation inside `TL₃(d)`

Let `e₁, e₂` satisfy the Temperley–Lieb relations `eᵢ² = d eᵢ`, `e₁e₂e₁ = e₁`,
`e₂e₁e₂ = e₂`, and write `u₁(a) = 1 + a e₁`, `u₂(b) = 1 + b e₂`.

* `u1u2u1_expand`: `u₁(a)u₂(b)u₁(c) = 1 + D e₁ + b e₂ + ab e₁e₂ + bc e₂e₁`
  with `D = a + c + d a c + a b c`.
* `u2u1u2_expand`: the mirror expansion of `u₂(a')u₁(b')u₂(c')`.
* `starTriangle_residue`: for `D ≠ 0`, the right side `u₂(bc/D) u₁(D) u₂(ab/D)` agrees with
  the left in every coordinate except `e₂`, where it differs by `−d·abc·(D − b)/D²`.

So the electrical relation `u₁(a)u₂(b)u₁(c) = u₂(bc/D)u₁(D)u₂(ab/D)` of
Lam–Pylyavskyy holds exactly when `d = 0` (their electrical case), and for `d ≠ 0`
it holds on the locus `D = b` (for `abc ≠ 0`). With `a = b = c` that locus is
`1 + d a + a² = 0`, the uniform crossing `1 + a e` of the Kauffman bracket.

-- Ref: [lam-pylyavskyy2015] https://doi.org/10.2140/ant.2015.9.1401
-/

namespace QOU.GrobnerShirshov.ElectricalTL

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- Temperley–Lieb relations for two adjacent generators with loop value `d`. -/
structure TLPair (d : K) (e₁ e₂ : A) : Prop where
  sq₁ : e₁ * e₁ = d • e₁
  sq₂ : e₂ * e₂ = d • e₂
  b₁ : e₁ * e₂ * e₁ = e₁
  b₂ : e₂ * e₁ * e₂ = e₂

/-- `1 + t e`. -/
def u (t : K) (e : A) : A := 1 + t • e

theorem u1u2u1_expand {d : K} {e₁ e₂ : A} (h : TLPair d e₁ e₂) (a b c : K) :
    u a e₁ * u b e₂ * u c e₁ =
      1 + (a + c + d * a * c + a * b * c) • e₁ + b • e₂ + (a * b) • (e₁ * e₂) +
        (b * c) • (e₂ * e₁) := by
  have b1 : e₁ * (e₂ * e₁) = e₁ := by rw [← mul_assoc, h.b₁]
  simp only [u, add_mul, mul_add, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, smul_smul,
    mul_assoc, b1, h.sq₁]
  module

theorem u2u1u2_expand {d : K} {e₁ e₂ : A} (h : TLPair d e₁ e₂) (a' b' c' : K) :
    u a' e₂ * u b' e₁ * u c' e₂ =
      1 + b' • e₁ + (a' + c' + d * a' * c' + a' * b' * c') • e₂ + (b' * c') • (e₁ * e₂) +
        (a' * b') • (e₂ * e₁) := by
  have b2 : e₂ * (e₁ * e₂) = e₂ := by rw [← mul_assoc, h.b₂]
  simp only [u, add_mul, mul_add, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, smul_smul,
    mul_assoc, b2, h.sq₂]
  module

/-- With `a' = bc/D`, `b' = D`, `c' = ab/D`, the two sides differ by exactly
`−d·abc·(D − b)/D² · e₂`. Here `D` is a unit and `/D` is `Ring.inverse D`. -/
theorem starTriangle_residue {d : K} {e₁ e₂ : A} (h : TLPair d e₁ e₂) (a b c : K)
    (hD : IsUnit (a + c + d * a * c + a * b * c)) :
    let D := a + c + d * a * c + a * b * c
    u (b * c * Ring.inverse D) e₂ * u D e₁ * u (a * b * Ring.inverse D) e₂ -
        u a e₁ * u b e₂ * u c e₁ =
      (-(d * a * b * c * (D - b) * Ring.inverse D ^ 2)) • e₂ := by
  intro D
  have hI : D * Ring.inverse D = 1 := Ring.mul_inverse_cancel D hD
  have hDdef : D = a + c + d * a * c + a * b * c := rfl
  rw [u2u1u2_expand h, u1u2u1_expand h]
  have e1 : D * (a * b * Ring.inverse D) = a * b := by linear_combination (a * b) * hI
  have e2 : b * c * Ring.inverse D * D = b * c := by linear_combination (b * c) * hI
  have e3 : b * c * Ring.inverse D + a * b * Ring.inverse D +
        d * (b * c * Ring.inverse D) * (a * b * Ring.inverse D) +
        b * c * (a * b * Ring.inverse D)
      = b - d * a * b * c * (D - b) * Ring.inverse D ^ 2 := by
    linear_combination (b + d * a * b * c * Ring.inverse D) * hI - b * Ring.inverse D * hDdef
  rw [e1, e2, e3]
  simp only [D]
  module

/-- Lam–Pylyavskyy: at `d = 0` the electrical star–triangle relation holds for all `a, b, c`
with `a + c + abc` a unit. -/
theorem electrical_starTriangle {e₁ e₂ : A} (h : TLPair (0 : K) e₁ e₂) (a b c : K)
    (hD : IsUnit (a + c + a * b * c)) :
    u a e₁ * u b e₂ * u c e₁ =
      u (b * c * Ring.inverse (a + c + a * b * c)) e₂ * u (a + c + a * b * c) e₁ *
        u (a * b * Ring.inverse (a + c + a * b * c)) e₂ := by
  have hD0 : IsUnit (a + c + 0 * a * c + a * b * c) := by simpa using hD
  have := starTriangle_residue h a b c hD0
  simp only [zero_mul, add_zero, neg_zero, zero_smul] at this
  exact (sub_eq_zero.mp this).symm

end QOU.GrobnerShirshov.ElectricalTL
