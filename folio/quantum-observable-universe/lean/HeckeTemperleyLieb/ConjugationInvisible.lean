import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Tactic.Ring

/-!
# The complex bit C cannot be seen by anything built from `q` over `ℚ`

Bean `qou-pm7s` (sign bits χ and C). Every Markov-trace observable of a braid word is a rational
function of `q` with rational coefficients (Jones normal form; convention D has
`z = q³/(q²+1)`). This file proves the general fact behind "C is invisible at real `q₀`": a ring
automorphism `σ` that fixes `q` fixes every such value.

* `fixes_poly_eval`: `σ (f(q)) = f(q)` for `f ∈ ℤ[X]`.
* `fixes_ratio`: the same for `f(q)·g(q)⁻¹·q⁻ⁿ`, the shape of every trace value at a point where the
  denominator is invertible.

Complex conjugation fixes a real `q₀`, so it fixes every trace observable at `q₀`. Together with
the corpus results that Bring's conjugation `c` is a central, fixed-point-free isometry
(`BringReflectionParity`, so Bring is reflexible) and that the Dirac relations are symmetric under
`γ ↦ −γ` (`OneOrderingSignBits`, PR 11357), C is not fixed by sl₂ data, Bring data, Dirac data or
any trace. It can be seen only relative to a chosen `√−1`: it is the orientation of the one
archimedean step (choice of complex embedding). Nothing here adopts a choice.

Any commutative ring; no analysis; no empirical input.
-/

namespace QOU.IwahoriHecke.ConjugationInvisible

open Polynomial

variable {K : Type*} [CommRing K]

theorem fixes_poly_eval (σ : K →+* K) (q : K) (hσ : σ q = q) (f : ℤ[X]) :
    σ (f.eval₂ (Int.castRingHom K) q) = f.eval₂ (Int.castRingHom K) q := by
  rw [Polynomial.hom_eval₂, hσ]
  congr 1
  exact RingHom.ext_int _ _

theorem fixes_ratio (σ : K →+* K) (q : Kˣ) (hσ : σ q = q) (f g : ℤ[X]) (u : Kˣ)
    (hu : (u : K) = g.eval₂ (Int.castRingHom K) q) (n : ℕ) :
    σ (f.eval₂ (Int.castRingHom K) q * ((u⁻¹ : Kˣ) : K) * ((q⁻¹ : Kˣ) : K) ^ n) =
      f.eval₂ (Int.castRingHom K) q * ((u⁻¹ : Kˣ) : K) * ((q⁻¹ : Kˣ) : K) ^ n := by
  have hu' : σ (u : K) = u := by rw [hu, fixes_poly_eval σ q hσ]
  have hinv : ∀ w : Kˣ, σ w = w → σ ((w⁻¹ : Kˣ) : K) = ((w⁻¹ : Kˣ) : K) := by
    intro w hw
    have h1 : σ (w : K) * σ ((w⁻¹ : Kˣ) : K) = 1 := by
      rw [← map_mul, ← Units.val_mul, mul_inv_cancel, Units.val_one, map_one]
    rw [hw] at h1
    calc σ ((w⁻¹ : Kˣ) : K) = ((w⁻¹ : Kˣ) : K) * ((w : K) * σ ((w⁻¹ : Kˣ) : K)) := by
            rw [← mul_assoc, ← Units.val_mul, inv_mul_cancel, Units.val_one, one_mul]
      _ = ((w⁻¹ : Kˣ) : K) := by rw [h1, mul_one]
  rw [map_mul, map_mul, map_pow, fixes_poly_eval σ q hσ, hinv u hu', hinv q hσ]

end QOU.IwahoriHecke.ConjugationInvisible
