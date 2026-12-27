/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.FinrankPolesLEZero

set_option autoImplicit false

/-!
# Divisors on a compact Riemann surface: `IsCanonical.isPrincipal_sub`

Archimedean step: T3 `IsCanonical.isPrincipal_sub`
-/

open Filter Topology RiemannRoch

open scoped Manifold ContDiff

namespace RiemannSurfaceField

section divisors

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X]

variable [CompactSpace X] [IsManifold 𝓘(ℂ) 1 X]

/-- **The canonical class is unique.** Two canonical divisors differ by the divisor of a meromorphic function.

*Proof.* Riemann–Roch for `W` with `D = 0` and `D = W` gives `dim L(W) = g` and `deg W = 2g - 2`, and the same for `W'`. With `D = W'` it
then gives `dim L(W - W') = 1`, and `dim L(W' - W) = 1` in the same way. The product of nonzero functions in the two spaces has no
poles, so it is constant, and the two bounds are equalities. ∎ -/
theorem IsCanonical.isPrincipal_sub {g : ℕ} {W W' : X →₀ ℤ} (h : IsCanonical g W) (h' : IsCanonical g W') : IsPrincipal (W - W') := by
  have hz := finrank_polesLE_zero (X := X)
  have key : ∀ {W W' : X →₀ ℤ}, IsCanonical g W → IsCanonical g W' → ∃ f : MeroFun X, f ≠ 0 ∧ ∀ p, -(W - W') p ≤ MeroFun.ordAt p f := by
    intro W W' h h'
    have a1 := h 0
    have a2 := h' 0
    have a3 := h' W'
    have a4 := h W'
    rw [sub_zero, hz, Finsupp.sum_zero_index] at a1 a2
    rw [sub_self, hz] at a3
    have a5 : Module.finrank ℂ (polesLE (W - W')) = 1 := by omega
    obtain ⟨⟨f, hf⟩, hne, -⟩ := finrank_eq_one_iff'.1 a5
    have f0 : f ≠ 0 := fun e => hne (Subtype.ext e)
    exact ⟨f, f0, fun p => (hf p).resolve_left f0⟩
  obtain ⟨f, f0, hf⟩ := key h h'
  obtain ⟨f', f0', hf'⟩ := key h' h
  have hle : ∀ p, 0 ≤ MeroFun.ordAt p f + MeroFun.ordAt p f' := fun p => by
    have h1 := hf p
    have h2 := hf' p
    rw [Finsupp.sub_apply] at h1 h2
    omega
  obtain ⟨c, hc⟩ := isCurveOn.regular (f * f') (mul_ne_zero f0 f0') fun p => (isCurveOn.mul p f f' f0 f0').symm ▸ hle p
  have c0 : c ≠ 0 := fun e => mul_ne_zero f0 f0' (by rw [← hc, e, map_zero])
  refine ⟨f', f0', fun p => ?_⟩
  have h1 := hf p
  have h2 := hf' p
  have h3 := isCurveOn.mul p f f' f0 f0'
  rw [← hc, isCurveOn.const p c c0] at h3
  rw [Finsupp.sub_apply] at h1 h2 ⊢
  omega

end divisors

end RiemannSurfaceField
