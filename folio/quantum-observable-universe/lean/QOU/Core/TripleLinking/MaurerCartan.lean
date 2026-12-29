import Mathlib.Algebra.Quaternion
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-!
# The volume form of the 3-sphere on a product of two maps: algebra over a commutative ring

For a map `f` into the unit quaternions the left logarithmic derivatives `A i = f̄ ∂ᵢf` are imaginary, and the pulled
back volume form is `vol3 (A 0) (A 1) (A 2)`. For a product `f g` it is `vol3` of `A i + B i`, `B i = (∂ᵢg) ḡ`.
`vol3_add` says that `2 vol3 (A + B) - 2 vol3 A - 2 vol3 B` is a divergence, for all `A`, `B` that satisfy the
Maurer-Cartan equations. This is the reason why the degree of maps into the 3-sphere is additive.
All statements hold over every commutative ring.

-- Ref: [dgkmsv2009] §2; the identity is the standard cocycle identity for the Wess-Zumino form.
-/

set_option autoImplicit false

open scoped Quaternion

namespace QOU.TripleLinking

variable {R : Type*} [CommRing R]

/-- The volume form `- Re (a b c)` of three imaginary quaternions, `det (a, b, c)`. -/
def vol3 (a b c : ℍ[R]) : R := -(a * b * c).re

/-- An imaginary quaternion. -/
def IsIm (a : ℍ[R]) : Prop := a.re = 0

lemma vol3_eq_det {a b c : ℍ[R]} (ha : IsIm a) (hb : IsIm b) (hc : IsIm c) : vol3 a b c =
    a.imI * (b.imJ * c.imK - b.imK * c.imJ) - a.imJ * (b.imI * c.imK - b.imK * c.imI) + a.imK * (b.imI * c.imJ - b.imJ * c.imI) := by
  simp only [IsIm] at ha hb hc
  simp only [vol3, Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul, ha, hb, hc]
  ring

/-- **The volume form of a product.** `dA k i` and `dB k i` stand for `∂ₖ A i` and `∂ₖ B i`. -/
theorem vol3_add {A B : Fin 3 → ℍ[R]} {dA dB : Fin 3 → Fin 3 → ℍ[R]} (hA : ∀ i, IsIm (A i)) (hB : ∀ i, IsIm (B i))
    (hdA : ∀ k i, dA k i - dA i k = A i * A k - A k * A i) (hdB : ∀ k i, dB k i - dB i k = B k * B i - B i * B k) :
    2 * vol3 (A 0 + B 0) (A 1 + B 1) (A 2 + B 2) = 2 * vol3 (A 0) (A 1) (A 2) + 2 * vol3 (B 0) (B 1) (B 2) +
      ((dA 0 1 * B 2 + A 1 * dB 0 2 - (dA 0 2 * B 1 + A 2 * dB 0 1)).re +
        (dA 1 2 * B 0 + A 2 * dB 1 0 - (dA 1 0 * B 2 + A 0 * dB 1 2)).re +
        (dA 2 0 * B 1 + A 0 * dB 2 1 - (dA 2 1 * B 0 + A 1 * dB 2 0)).re) := by
  have e : (dA 0 1 * B 2 + A 1 * dB 0 2 - (dA 0 2 * B 1 + A 2 * dB 0 1)) +
        (dA 1 2 * B 0 + A 2 * dB 1 0 - (dA 1 0 * B 2 + A 0 * dB 1 2)) +
        (dA 2 0 * B 1 + A 0 * dB 2 1 - (dA 2 1 * B 0 + A 1 * dB 2 0)) =
      (dA 0 1 - dA 1 0) * B 2 + (dA 1 2 - dA 2 1) * B 0 + (dA 2 0 - dA 0 2) * B 1
        + A 1 * (dB 0 2 - dB 2 0) + A 2 * (dB 1 0 - dB 0 1) + A 0 * (dB 2 1 - dB 1 2) := by noncomm_ring
  rw [← Quaternion.re_add, ← Quaternion.re_add, e, hdA 0 1, hdA 1 2, hdA 2 0, hdB 0 2, hdB 1 0, hdB 2 1]
  simp only [IsIm] at hA hB
  simp only [vol3, Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul, Quaternion.re_add,
    Quaternion.imI_add, Quaternion.imJ_add, Quaternion.imK_add, Quaternion.re_sub, Quaternion.imI_sub, Quaternion.imJ_sub,
    Quaternion.imK_sub, hA, hB]
  ring

lemma vol3_cyc (a b c : ℍ[R]) : vol3 b c a = vol3 a b c := by
  simp only [vol3, Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul]; ring

/-- If `f`, `f'` have `f̄ f = 1` and `f̄ f' + f̄' f = 0`, then `f̄ f'` is imaginary, over a ring in which `2` is regular. -/
lemma isIm_of_star (h2 : IsRegular (2 : R)) {f f' : ℍ[R]} (h : star f * f' + star f' * f = 0) : IsIm (star f * f') := by
  have e : star f' * f = star (star f * f') := by simp
  rw [e] at h
  have := congrArg QuaternionAlgebra.re h
  refine h2.left ?_
  simp only [Quaternion.re_add, Quaternion.re_star, Quaternion.re_zero] at this
  simp only [mul_zero]
  linear_combination this

/-- `vol3` is invariant under conjugation by a unit quaternion. -/
lemma vol3_conj {g : ℍ[R]} (hg : g * star g = 1) (a b c : ℍ[R]) :
    vol3 (star g * a * g) (star g * b * g) (star g * c * g) = vol3 a b c := by
  have e : star g * a * g * (star g * b * g) * (star g * c * g) = star g * (a * b * c * g) := by
    calc _ = star g * a * (g * star g) * b * (g * star g) * c * g := by noncomm_ring
      _ = _ := by rw [hg]; noncomm_ring
  have h : ∀ x y : ℍ[R], (x * y).re = (y * x).re := fun x y => by simp only [Quaternion.re_mul]; ring
  simp only [vol3, e]
  rw [h, mul_assoc, hg, mul_one]

end QOU.TripleLinking
