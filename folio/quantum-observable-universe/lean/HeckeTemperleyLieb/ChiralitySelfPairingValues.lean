import HeckeTemperleyLieb.MarkovTraceUnique
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Values of the braid self-pairing on the trefoil and the figure-eight

The self-pairing of a braid `β` in the Hecke algebra `H_3` is `τ(β β*)`, for a trace `τ` with
`τ(1) = 1`. This file evaluates it for the three possible meanings of `β*`:

* `β* = β⁻¹` (`selfPairing_inverse`): the value is `1` for every braid;
* `β*` the mirror, letters inverted and order kept: `trefoil_mirror_two` gives `1` for the trefoil
  as the closure of `σ₁³` on two strands, and `trefoil_mirror_three` gives another value for the
  same knot as the closure of `σ₁³σ₂` on three strands. So the mirror pairing is not a function of
  the knot. `figureEight_mirror` gives that same second value for the figure-eight;
* `β*` the reversed word, order reversed and letters kept: `trefoil_reverse` and
  `figureEight_reverse`. The first differs from `1 + 3h` by `3(z - 1)h` to first order
  (`trefoil_reverse_sub`), and the second from `1 - h²` by `h²` times a factor that is `2 - z²`
  at `h = 0` (`figureEight_reverse_sub`).

`borromean_mirror` and `borromean_reverse` give the values on the Borromean braid `(σ₁σ₂⁻¹)³`;
neither has a term in `h²`.

The algebra enters only through its relations: `s₁, s₂` with `sᵢ² = 1 + h sᵢ` and the braid
relation. The trace enters only through linearity, `τ(xy) = τ(yx)`, `τ(1) = 1`,
`τ(s₁) = τ(s₂) = z` and `τ(s₁s₂) = z²`, which are the values of the Ocneanu trace with parameter
`z`. `tracedHecke3_of_family` checks them for every Markov trace family on the Hecke tower, and
`SeminormalRep.ocneanuMarkovTraceEveryZ` constructs such a family for every `z` over a field in
which `q` is not a root of unity, so the hypotheses are met with `z` free. The inverse of `sᵢ`
is `sᵢ - h`. Everything is over an arbitrary commutative ring.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.ChiralitySelfPairing

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- Two generators of `H_3` with the values of a normalised Markov trace on them. -/
structure TracedHecke3 (h z : R) (s₁ s₂ : A) (τ : A →ₗ[R] R) : Prop where
  quad₁ : s₁ * s₁ = 1 + h • s₁
  quad₂ : s₂ * s₂ = 1 + h • s₂
  braid : s₂ * (s₁ * s₂) = s₁ * (s₂ * s₁)
  tr_comm : ∀ x y, τ (x * y) = τ (y * x)
  tr_one : τ 1 = 1
  tr_s₁ : τ s₁ = z
  tr_s₂ : τ s₂ = z
  tr_s₁s₂ : τ (s₁ * s₂) = z ^ 2

/-- With `β* = β⁻¹` the self-pairing is `τ(1)` for every invertible `β`. -/
theorem selfPairing_inverse (τ : A →ₗ[R] R) (β : Aˣ) : τ (β * (β⁻¹ : Aˣ)) = τ 1 := by
  rw [Units.mul_inv]

variable {h z : R} {s₁ s₂ : A} {τ : A →ₗ[R] R}

namespace TracedHecke3

variable (H : TracedHecke3 h z s₁ s₂ τ)
include H

/-- `s₁ - h` is the inverse of `s₁`. -/
theorem s₁_mul_inv : s₁ * (s₁ - h • 1) = 1 := by
  rw [mul_sub, H.quad₁, mul_smul_comm, mul_one, add_sub_cancel_right]

/-- `s₂ - h` is the inverse of `s₂`. -/
theorem s₂_mul_inv : s₂ * (s₂ - h • 1) = 1 := by
  rw [mul_sub, H.quad₂, mul_smul_comm, mul_one, add_sub_cancel_right]

theorem quad₁_assoc (x : A) : s₁ * (s₁ * x) = x + h • (s₁ * x) := by
  rw [← mul_assoc, H.quad₁, add_mul, one_mul, smul_mul_assoc]

theorem quad₂_assoc (x : A) : s₂ * (s₂ * x) = x + h • (s₂ * x) := by
  rw [← mul_assoc, H.quad₂, add_mul, one_mul, smul_mul_assoc]

theorem braid_assoc (x : A) : s₂ * (s₁ * (s₂ * x)) = s₁ * (s₂ * (s₁ * x)) := by
  simpa only [mul_assoc] using congrArg (· * x) H.braid

theorem tr_s₂s₁ : τ (s₂ * s₁) = z ^ 2 := by rw [H.tr_comm, H.tr_s₁s₂]

theorem tr_s₁s₂s₁ : τ (s₁ * (s₂ * s₁)) = z + h * z ^ 2 := by
  rw [H.tr_comm, mul_assoc, H.quad₁, mul_add, mul_one, mul_smul_comm, map_add, map_smul, H.tr_s₂,
    H.tr_s₂s₁, smul_eq_mul]

end TracedHecke3

/-- Reduce a word to the basis `1, s₁, s₂, s₁s₂, s₂s₁, s₁s₂s₁` and evaluate the trace. -/
macro "hecke_eval" H:ident : tactic => `(tactic| (
  simp only [pow_succ, pow_zero, one_mul, mul_assoc, sub_mul, mul_sub, add_mul, mul_add,
    smul_mul_assoc, mul_smul_comm, mul_one, ($H).quad₁, ($H).quad₂, ($H).braid,
    ($H).quad₁_assoc, ($H).quad₂_assoc, ($H).braid_assoc, smul_sub, smul_add, map_add, map_sub,
    map_smul, ($H).tr_one, ($H).tr_s₁, ($H).tr_s₂, ($H).tr_s₁s₂, ($H).tr_s₂s₁, ($H).tr_s₁s₂s₁,
    smul_eq_mul]
  ring))

/-- Mirror pairing, trefoil as `σ₁³` on two strands. -/
theorem trefoil_mirror_two (H : TracedHecke3 h z s₁ s₂ τ) :
    τ (s₁ ^ 3 * (s₁ - h • 1) ^ 3) = 1 := by hecke_eval H

/-- Mirror pairing, trefoil as `σ₁³σ₂` on three strands. -/
theorem trefoil_mirror_three (H : TracedHecke3 h z s₁ s₂ τ) :
    τ (s₁ ^ 3 * s₂ * ((s₁ - h • 1) ^ 3 * (s₂ - h • 1))) =
      z ^ 2 - z * h * (1 + h ^ 2) ^ 2 - (1 - z ^ 2) * h ^ 2 * (2 + h ^ 2) := by hecke_eval H

/-- Mirror pairing, figure-eight as `(σ₁σ₂⁻¹)²`. -/
theorem figureEight_mirror (H : TracedHecke3 h z s₁ s₂ τ) :
    τ ((s₁ * (s₂ - h • 1)) ^ 2 * ((s₁ - h • 1) * s₂) ^ 2) =
      z ^ 2 - z * h * (1 + h ^ 2) ^ 2 - (1 - z ^ 2) * h ^ 2 * (2 + h ^ 2) := by hecke_eval H

/-- Reversal pairing, trefoil as `σ₁³`. -/
theorem trefoil_reverse (H : TracedHecke3 h z s₁ s₂ τ) :
    τ (s₁ ^ 3 * s₁ ^ 3) = 1 + 3 * z * h + 3 * h ^ 2 + 4 * z * h ^ 3 + h ^ 4 + z * h ^ 5 := by
  hecke_eval H

/-- Reversal pairing, figure-eight as `(σ₁σ₂⁻¹)²`. -/
theorem figureEight_reverse (H : TracedHecke3 h z s₁ s₂ τ) :
    τ ((s₁ * (s₂ - h • 1)) ^ 2 * ((s₂ - h • 1) * s₁) ^ 2) =
      1 + (1 + z * h - z ^ 2) * h ^ 2 * (1 + h ^ 2) ^ 2 := by hecke_eval H

/-- Mirror pairing, Borromean rings as `(σ₁σ₂⁻¹)³`. -/
theorem borromean_mirror (H : TracedHecke3 h z s₁ s₂ τ) :
    τ ((s₁ * (s₂ - h • 1)) ^ 3 * ((s₁ - h • 1) * s₂) ^ 3) =
      1 - (1 + z * h - z ^ 2) * h ^ 4 * (2 + h ^ 2) ^ 2 := by hecke_eval H

/-- Reversal pairing, Borromean rings as `(σ₁σ₂⁻¹)³`. -/
theorem borromean_reverse (H : TracedHecke3 h z s₁ s₂ τ) :
    τ ((s₁ * (s₂ - h • 1)) ^ 3 * ((s₂ - h • 1) * s₁) ^ 3) =
      1 + (1 + z * h - z ^ 2) * h ^ 6 * (2 + h ^ 2) ^ 2 := by hecke_eval H

/-! ### Comparison with `1 - h²` and `1 + 3h` -/

/-- The reversal pairing of the figure-eight differs from `1 - h²` by `h²` times a factor whose
value at `h = 0` is `2 - z²`. -/
theorem figureEight_reverse_sub (H : TracedHecke3 h z s₁ s₂ τ) :
    τ ((s₁ * (s₂ - h • 1)) ^ 2 * ((s₂ - h • 1) * s₁) ^ 2) - (1 - h ^ 2) =
      h ^ 2 * (1 + (1 + z * h - z ^ 2) * (1 + h ^ 2) ^ 2) := by
  rw [figureEight_reverse H]
  ring

/-- The reversal pairing of the trefoil differs from `1 + 3h` by `3(z - 1)h` to first order. -/
theorem trefoil_reverse_sub (H : TracedHecke3 h z s₁ s₂ τ) :
    τ (s₁ ^ 3 * s₁ ^ 3) - (1 + 3 * h) =
      3 * (z - 1) * h + h ^ 2 * (3 + 4 * z * h + h ^ 2 + z * h ^ 3) := by
  rw [trefoil_reverse H]
  ring

/-- **Values of the self-pairing** (`prop:chirality-self-pairing-values`): `1` for the inverse;
for the mirror, `1` on `σ₁³` and one common value on `σ₁³σ₂` and `(σ₁σ₂⁻¹)²`; for the reversal,
the two stated polynomials, the second differing from `1 - h²` by the stated multiple of `h²`. -/
theorem chirality_self_pairing_values (H : TracedHecke3 h z s₁ s₂ τ) :
    (∀ β : Aˣ, τ (β * (β⁻¹ : Aˣ)) = 1) ∧
    τ (s₁ ^ 3 * (s₁ - h • 1) ^ 3) = 1 ∧
    τ (s₁ ^ 3 * s₂ * ((s₁ - h • 1) ^ 3 * (s₂ - h • 1))) =
      z ^ 2 - z * h * (1 + h ^ 2) ^ 2 - (1 - z ^ 2) * h ^ 2 * (2 + h ^ 2) ∧
    τ ((s₁ * (s₂ - h • 1)) ^ 2 * ((s₁ - h • 1) * s₂) ^ 2) =
      z ^ 2 - z * h * (1 + h ^ 2) ^ 2 - (1 - z ^ 2) * h ^ 2 * (2 + h ^ 2) ∧
    τ (s₁ ^ 3 * s₁ ^ 3) = 1 + 3 * z * h + 3 * h ^ 2 + 4 * z * h ^ 3 + h ^ 4 + z * h ^ 5 ∧
    τ ((s₁ * (s₂ - h • 1)) ^ 2 * ((s₂ - h • 1) * s₁) ^ 2) =
      1 + (1 + z * h - z ^ 2) * h ^ 2 * (1 + h ^ 2) ^ 2 ∧
    τ ((s₁ * (s₂ - h • 1)) ^ 2 * ((s₂ - h • 1) * s₁) ^ 2) - (1 - h ^ 2) =
      h ^ 2 * (1 + (1 + z * h - z ^ 2) * (1 + h ^ 2) ^ 2) :=
  ⟨fun β => (selfPairing_inverse τ β).trans H.tr_one, trefoil_mirror_two H,
    trefoil_mirror_three H, figureEight_mirror H, trefoil_reverse H, figureEight_reverse H,
    figureEight_reverse_sub H⟩

/-! ### The Markov traces of the Hecke tower satisfy the hypotheses -/

open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion

/-- The two generators of `H_3`, with the trace of any Markov trace family of parameter `z`. -/
theorem tracedHecke3_of_family {q qi : R} (hq : q * qi = 1) (U : MarkovTraceFamily R q qi z) :
    TracedHecke3 (q - qi) z (σ R q qi 2 0) (σ R q qi 2 1) (U.tr 2) where
  quad₁ := by rw [σ_quadratic_qou R q qi 2 hq, add_comm]
  quad₂ := by rw [σ_quadratic_qou R q qi 2 hq, add_comm]
  braid := by
    have h := σ_braid R q qi 2 0 (by decide)
    rw [← mul_assoc, ← mul_assoc]
    exact h.symm
  tr_comm := U.tr_cyclic 2
  tr_one := U.tr_one 2
  tr_s₁ := by
    have h := U.tr_incl 1 (σ R q qi 1 (Fin.last 0))
    rw [heckeIncl_σ, U.param_eq] at h
    exact h
  tr_s₂ := by
    have h := U.tr_markov 1 1
    rw [map_one, one_mul, U.tr_one, mul_one] at h
    exact h
  tr_s₁s₂ := by
    have h := U.tr_markov 1 (σ R q qi 1 (Fin.last 0))
    rw [heckeIncl_σ, U.param_eq, ← sq] at h
    exact h

end QOU.BraidKnot.ChiralitySelfPairing
