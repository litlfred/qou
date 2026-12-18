import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination

/-!
# The q-hyperbolic lift of a transposition is a reflection, and it keeps the reactor entry zero

Results of probe P8 (`docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-results.md` §P8).

* `qHyperbolic_sq` — let `σ` in an `R`-algebra satisfy the Hecke relation
  `σ² = (q − q⁻¹)σ + 1`, and let `s`, `c`, `c'` satisfy `2s = q − q⁻¹`, `c² = s² + 1`,
  `c c' = 1` (at real `q = e^λ`: `s = sinh λ`, `c = cosh λ`). Then
  `t = c'(σ − s)` satisfies `t² = 1`. The bare generator `σ`, with eigenvalues
  `q` and `−q⁻¹`, is not an involution; `t` is.
* `reflection_even_odd_orthogonal` — for a symmetric bilinear form `B` and an involution `t`
  that is self-adjoint for `B`, a `t`-even vector and a `t`-odd vector are `B`-orthogonal,
  provided `2` is not a zero divisor.
* `reactor_entry_vanishes` — let the charged-lepton lift be `L = t ∘ M`, where `t` is one of
  the neutrino Klein reflections, and let `u` be fixed by both `t` and `M`. Then `L u = u`,
  and `u` is `B`-orthogonal to the `t`-odd neutrino vector. That orthogonality is the zero
  reactor entry of P8. In P8 the word `[1,2,3,2]` gives `L = t₁ (t₂ t₃ t₂)`, and the
  fixed vector of `L` is the common `+1` vector of `t₁` and `t₂t₃t₂`; probe-verified at
  `q₀` to `5e-51`. The existence of that common vector is a dimension count (two planes in a
  3-space) and is a hypothesis here, not proved.

Everything is over a commutative ring (strangler §7c): no fields, no matrices, no measured values.
-/

namespace QOU.StandardModel.QHyperbolicKlein

section Involution

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The q-hyperbolic normalisation of a Hecke generator squares to one. -/
theorem qHyperbolic_sq (q qi s c c' : R) (σ : A)
    (hecke : σ * σ = algebraMap R A (q - qi) * σ + 1)
    (hs : s + s = q - qi) (hc : c * c = s * s + 1) (hcc : c * c' = 1) :
    (algebraMap R A c' * (σ - algebraMap R A s)) *
      (algebraMap R A c' * (σ - algebraMap R A s)) = 1 := by
  have hcomm : ∀ (r : R) (x : A), algebraMap R A r * x = x * algebraMap R A r :=
    fun r x => (Algebra.commutes r x)
  -- (σ - s)^2 = σ^2 - 2 s σ + s^2 = 1 + s^2 = c^2
  have key : (σ - algebraMap R A s) * (σ - algebraMap R A s) = algebraMap R A (c * c) := by
    have e1 : (σ - algebraMap R A s) * (σ - algebraMap R A s)
        = σ * σ - algebraMap R A (s + s) * σ + algebraMap R A (s * s) := by
      rw [map_add, map_mul, add_mul, mul_sub, sub_mul, sub_mul, hcomm s σ]
      abel
    rw [e1, hecke, hs, hc, map_add, map_one]
    abel
  calc (algebraMap R A c' * (σ - algebraMap R A s)) *
        (algebraMap R A c' * (σ - algebraMap R A s))
      = algebraMap R A c' * algebraMap R A c' *
          ((σ - algebraMap R A s) * (σ - algebraMap R A s)) := by
        rw [mul_assoc, ← mul_assoc (σ - _) , ← hcomm c' (σ - _)]
        simp only [mul_assoc]
    _ = algebraMap R A (c' * c' * (c * c)) := by rw [key, ← map_mul, ← map_mul]
    _ = 1 := by
        have : c' * c' * (c * c) = 1 := by linear_combination (c * c' + 1) * hcc
        rw [this, map_one]

/-- The Hecke inverse: `σ⁻¹ = σ - (q - q⁻¹)`. In the seminormal module this is also `σ(q⁻¹)`,
so it is the image of `σ` under the bar involution (P11 probe). -/
theorem hecke_inverse (q qi : R) (σ : A)
    (hecke : σ * σ = algebraMap R A (q - qi) * σ + 1) :
    σ * (σ - algebraMap R A (q - qi)) = 1 := by
  rw [mul_sub, hecke, ← Algebra.commutes]
  abel

/-- **The q-hyperbolic lift is bar-invariant** (P11). The bar involution sends `σ` to
`σ - (q - q⁻¹)` and `sinh λ` to `-sinh λ`, and fixes `cosh λ`; the lift
`t = (σ - sinh λ)/cosh λ` is unchanged. So the corpus CP image (the bar involution) acts on
every lifted residual generator as the identity: twist `X = 1`. -/
theorem qHyperbolic_bar_invariant (q qi s c' : R) (σ : A) (hs : s + s = q - qi) :
    algebraMap R A c' * ((σ - algebraMap R A (q - qi)) - algebraMap R A (-s)) =
      algebraMap R A c' * (σ - algebraMap R A s) := by
  rw [← hs, map_neg, map_add]
  abel_nf

end Involution

section Orthogonality

variable {R V : Type*} [CommRing R] [AddCommGroup V]

/-- A `t`-even vector and a `t`-odd vector are orthogonal for any form that is additive in
its second slot (`hneg`) and for which `t` is self-adjoint, when `2` is not a zero divisor.
Stated with plain functions so the module stays at pre-transcription stage `T2`. -/
theorem reflection_even_odd_orthogonal [IsDomain R] (h2 : (2 : R) ≠ 0)
    (B : V → V → R) (hneg : ∀ x y, B x (-y) = -B x y) (t : V → V)
    (hadj : ∀ x y, B (t x) y = B x (t y)) (u w : V)
    (hu : t u = u) (hw : t w = -w) : B u w = 0 := by
  have h : B u w = - B u w := by
    calc B u w = B (t u) w := by rw [hu]
      _ = B u (t w) := hadj u w
      _ = - B u w := by rw [hw, hneg]
  have h' : (2 : R) * B u w = 0 := by linear_combination h
  rcases mul_eq_zero.mp h' with h0 | h0
  · exact absurd h0 h2
  · exact h0

/-- **The reactor entry vanishes.** If the charged-lepton lift is `L = t ∘ M` with `t` a
neutrino Klein reflection, and `u` is fixed by both `t` and `M`, then `u` is an eigenvector
of `L` with eigenvalue `1`, and it is orthogonal to the `t`-odd neutrino vector `w`. -/
theorem reactor_entry_vanishes [IsDomain R] (h2 : (2 : R) ≠ 0)
    (B : V → V → R) (hneg : ∀ x y, B x (-y) = -B x y) (t M : V → V)
    (hadj : ∀ x y, B (t x) y = B x (t y)) (u w : V)
    (htu : t u = u) (hMu : M u = u) (hw : t w = -w) :
    (t ∘ M) u = u ∧ B u w = 0 :=
  ⟨by simp [hMu, htu], reflection_even_odd_orthogonal h2 B hneg t hadj u w htu hw⟩

end Orthogonality

end QOU.StandardModel.QHyperbolicKlein
