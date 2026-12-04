/-
  A trace is blind to interaction in the formal-group chart
  (review of the 25 Nov discussion, `docs/audits/2026-12-03-discussion-review.md` S6, S7).

  1. `trace_bch3`: for any `K`-linear `τ : A → K` with `τ (a * b) = τ (b * a)`, the trace of
     the Baker–Campbell–Hausdorff series truncated at order three is `τ X + τ Y`. Every term
     past degree one is a commutator, and `τ` kills commutators. So a binding functional that
     is a trace of the formal-group logarithm `log (exp X * exp Y)` cannot see the interaction
     at orders two or three. This is the formal-group form of the trace-only obstruction of
     `BondScaleUniversality`. Only the truncation at order three is proved here; the all-orders
     statement needs Dynkin's theorem that every higher BCH term is a Lie element.
  2. `normalized_expectation_smul`: a normalized expectation `τ (e * O) · (τ e)⁻¹` does not change
     when `τ` is rescaled by a unit scalar (`(τ e)⁻¹` is `Ring.inverse`, over a field `/ τ e`). A `q^{±3}` factor on a Schur element therefore
     cancels from every conditioned quantity, and can change only unconditioned traces.

  No measured input enters. The coefficients `1/2`, `1/12` are arbitrary scalars here: the
  identity holds for any coefficients, since the terms they multiply have zero trace.

  -- Ref: [serre1965] J.-P. Serre, Lie Algebras and Lie Groups, Part I, Ch. IV §7 (BCH).
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.Ring

namespace QOU.DiscussionReview

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- The commutator `[a, b] = a * b - b * a`. -/
def comm (a b : A) : A := a * b - b * a

/-- The Baker–Campbell–Hausdorff series of `log (exp X * exp Y)` truncated at order three:
`X + Y + ½[X,Y] + (1/12)([X,[X,Y]] + [Y,[Y,X]])`. Over a commutative ring `½` and `1/12` are
`Ring.inverse 2` and `Ring.inverse 12`, which are `2⁻¹` and `12⁻¹` over a field. -/
noncomputable def bch3 (X Y : A) : A :=
  X + Y + Ring.inverse (2 : K) • comm X Y + Ring.inverse (12 : K) • (comm X (comm X Y) + comm Y (comm Y X))

/-- A trace kills commutators. -/
theorem trace_comm (τ : A →ₗ[K] K) (hτ : ∀ a b : A, τ (a * b) = τ (b * a)) (a b : A) :
    τ (comm a b) = 0 := by
  unfold comm
  rw [map_sub, hτ, sub_self]

/-- **The trace of the third-order formal group law is additive.** -/
theorem trace_bch3 (τ : A →ₗ[K] K) (hτ : ∀ a b : A, τ (a * b) = τ (b * a)) (X Y : A) :
    τ (bch3 (K := K) X Y) = τ X + τ Y := by
  unfold bch3
  simp only [map_add, map_smul, trace_comm τ hτ, smul_eq_mul, mul_zero, add_zero]

/-- **A normalized expectation does not see a rescaling of the trace.** -/
theorem normalized_expectation_smul (τ : A →ₗ[K] K) {c : K} (hc : IsUnit c) (e O : A) :
    (c • τ) (e * O) * Ring.inverse ((c • τ) e) = τ (e * O) * Ring.inverse (τ e) := by
  simp only [LinearMap.smul_apply, smul_eq_mul]
  obtain ⟨u, rfl⟩ := hc
  rw [Ring.mul_inverse_rev' (Commute.all _ _), Ring.inverse_unit]
  calc (u : K) * τ (e * O) * (Ring.inverse (τ e) * ↑u⁻¹)
      = τ (e * O) * Ring.inverse (τ e) * ((u : K) * ↑u⁻¹) := by ring
    _ = τ (e * O) * Ring.inverse (τ e) := by rw [Units.mul_inv, mul_one]

end QOU.DiscussionReview
