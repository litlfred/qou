/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Quaternion
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import QOU.StandardModel.HiggsGaugeVertexWordsCustodialRho

/-!
# Discharge attempt for `HiggsCovariantWordCustodialShadow`: an exact obstruction

Bean `qou-huev`, audit `docs/audits/2026-12-25-huev-rho-custodial.md` §"Discharge attempt".

The premise of `HiggsGaugeVertexWordsCustodialRho` is that the corpus covariant derivative
`D = J₂ − 1`, `J₂ = s₁ s₀² s₁` (`YukawaCovariantReading.covD_eq`), acts on the Higgs object
`X_H = A ⊗ A*` as `L Φ − Φ (g' B k)`. In `J₂` the two Higgs strands are strands `0, 1` (the
Higgs leg sits on the crossing `s₀`: `CovariantHiggsReading.dhWord = covD · (s₀⁸ − 1)`), and
strand `2` passes once round the *pair*. This file shows that this word cannot be the chiral
gauge word, at every `q`.

## Results (no placeholder proof, no axiom, no matrix type, no fraction)

Generic `q` (Temperley–Lieb quotient, `V` two-dimensional): `U = q − s`, `U² = [2] U`,
`U₀ U₁ U₀ = U₀`. `U₀` is `η ∘ ε` on strands `0, 1` (the vacuum point and copoint of
`def:higgs-bidoublet-vacuum`) tensored with the identity on strand `2`.

1. `hecke_of_tl`: `s = q − U` satisfies the repo quadratic relation `s² = 1 + (q − q⁻¹) s`.
2. `jmShadow_on_vacuum`: `(s₁ + s₁ s₀ s₁) U₀ = q U₀`. The Jucys–Murphy element (the derivative
   per power of `h`) acts on the vacuum by the scalar `q`.
3. `jm_on_vacuum`: `J₂ U₀ = q² U₀`; `covD_on_vacuum`: `D U₀ = q (q − q⁻¹) U₀`.
   So `D η` is a fixed multiple of `η`: no field, no direction in `su(2)`, nothing that could be
   a `W` or a `B`. It is the framing scalar of the monodromy of strand `2` round the cable
   `X_H`, which by naturality of the braiding sees only the vacuum's total (diagonal) charge.

Classical shadow (`q = 1`, `X_H ≅ ℍ[R]`). The JM word is a monodromy of one probe strand round
both Higgs strands, so any field it carries enters both sides with the same letter `P`:
`Φ ↦ P Φ − Φ P` (diagonal, custodial `SU(2)_V`).

4. `kinetic_vacuum_axial`: `normSq (L (φ·1) − (φ·1) r) = φ² · normSq (L − r)`: masses come only
   from the axial difference `L − r`.
5. `diagonal_word_kills_vacuum`, `diagonal_kinetic_zero`: for the diagonal word (`r = L`) the
   vacuum word is `0` and every gauge mass vanishes.
6. `diagonal_ne_electroweak`: on integers the electroweak word `covWord` is nonzero on the vacuum
   while every diagonal word is zero; so no single-probe reading equals `covWord`.
7. `sideStrand_left_only`, `sideStrand_right_full`: the other strand assignment (gauge on the side
   strand `0`, Higgs on `1, 2`) couples the field to ONE factor of `X_H` with a full `su(2)` letter:
   left-only gives `ρ`-degenerate masses with `g' = 0`; right-only gives three `W_R` fields.
8. `fullRight_mixing`: a full right `SU(2)_R` letter `g_R (X₁ i + X₂ j + X₃ k)` mixes the charged
   `W` with `W_R`: `normSq (L − r) = Σ (g W_a − g_R X_a)²`. Hypercharge `= T₃ᴿ` (`X₁ = X₂ = 0`)
   is exactly the Cartan restriction, not supplied by the JM word.
9. `ChiralProbeSplit` (Conditional class, no instance) and `shadow_of_chiralProbeSplit`: the minimal
   extra premise. If the classical shadow splits into a left monodromy round `V_L` only, with an
   `su(2)` letter `L`, and a right monodromy round `V_R` only, with a Cartan letter `g' B k`, the
   premise `HiggsCovariantWordCustodialShadow` holds (the word equals `covWord`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.HiggsCovariantShadowObstruction

open Quaternion QOU.StandardModel.HiggsGaugeVertexWordsCustodialRho

/-! ### Generic `q`: the JM covariant derivative on the vacuum of `X_H` -/

section TemperleyLieb

variable {S A : Type*} [CommRing S] [Ring A] [Algebra S A]

/-- `s = q − U` with `U² = [2] U` satisfies the quadratic Hecke relation. -/
theorem hecke_of_tl (q qi : S) (U : A) (hq : qi * q = 1) (hU : U * U = (q + qi) • U) :
    (q • (1 : A) - U) * (q • (1 : A) - U) = 1 + (q - qi) • (q • (1 : A) - U) := by
  have e : (q • (1 : A) - U) * (q • (1 : A) - U) = (q * q) • (1 : A) - (q + q) • U + U * U := by
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    module
  have hs : q * q = 1 + (q - qi) * q := by linear_combination hq
  rw [e, hU, hs, add_smul, one_smul]
  module

variable {q qi : S} {U₀ U₁ s₀ s₁ : A}

private theorem s0_U0 (hU₀ : U₀ * U₀ = (q + qi) • U₀) (hs₀ : s₀ = q • (1 : A) - U₀) :
    s₀ * U₀ = (-qi) • U₀ := by
  rw [hs₀, sub_mul, smul_mul_assoc, one_mul, hU₀]; module

private theorem s1_U0 (hs₁ : s₁ = q • (1 : A) - U₁) : s₁ * U₀ = q • U₀ - U₁ * U₀ := by
  rw [hs₁, sub_mul, smul_mul_assoc, one_mul]

private theorem s0_U1U0 (hTL : U₀ * U₁ * U₀ = U₀) (hs₀ : s₀ = q • (1 : A) - U₀) :
    s₀ * (U₁ * U₀) = q • (U₁ * U₀) - U₀ := by
  rw [hs₀, sub_mul, smul_mul_assoc, one_mul, ← mul_assoc, hTL]

private theorem s1_U1U0 (hU₁ : U₁ * U₁ = (q + qi) • U₁) (hs₁ : s₁ = q • (1 : A) - U₁) :
    s₁ * (U₁ * U₀) = (-qi) • (U₁ * U₀) := by
  rw [hs₁, sub_mul, smul_mul_assoc, one_mul, ← mul_assoc, hU₁, smul_mul_assoc]; module

private theorem s0s1_U0 (hq : qi * q = 1) (hU₀ : U₀ * U₀ = (q + qi) • U₀)
    (hTL : U₀ * U₁ * U₀ = U₀) (hs₀ : s₀ = q • (1 : A) - U₀) (hs₁ : s₁ = q • (1 : A) - U₁) :
    s₀ * (s₁ * U₀) = (-q) • (U₁ * U₀) := by
  rw [s1_U0 hs₁, mul_sub, mul_smul_comm, s0_U0 hU₀ hs₀, s0_U1U0 hTL hs₀, smul_smul]
  linear_combination (norm := module) (-1 : S) • hq • U₀

private theorem s1s0s1_U0 (hq : qi * q = 1) (hU₀ : U₀ * U₀ = (q + qi) • U₀)
    (hU₁ : U₁ * U₁ = (q + qi) • U₁)
    (hTL : U₀ * U₁ * U₀ = U₀) (hs₀ : s₀ = q • (1 : A) - U₀) (hs₁ : s₁ = q • (1 : A) - U₁) :
    s₁ * (s₀ * (s₁ * U₀)) = U₁ * U₀ := by
  rw [s0s1_U0 hq hU₀ hTL hs₀ hs₁, mul_smul_comm, s1_U1U0 hU₁ hs₁, smul_smul]
  linear_combination (norm := module) hq • (U₁ * U₀)

/-- **The JM element acts on the vacuum by the scalar `q`.** `U₀ = η ∘ ε ⊗ id` (vacuum of
`X_H` on strands `0, 1`); the Jucys–Murphy element `s₁ + s₁ s₀ s₁` (the covariant derivative per
power of `h`) multiplies it by `q`, with no field-dependent part. -/
theorem jmShadow_on_vacuum (hq : qi * q = 1) (hU₀ : U₀ * U₀ = (q + qi) • U₀)
    (hU₁ : U₁ * U₁ = (q + qi) • U₁)
    (hTL : U₀ * U₁ * U₀ = U₀) (hs₀ : s₀ = q • (1 : A) - U₀) (hs₁ : s₁ = q • (1 : A) - U₁) :
    (s₁ + s₁ * s₀ * s₁) * U₀ = q • U₀ := by
  rw [add_mul, show s₁ * s₀ * s₁ * U₀ = s₁ * (s₀ * (s₁ * U₀)) by simp only [mul_assoc],
    s1s0s1_U0 hq hU₀ hU₁ hTL hs₀ hs₁, s1_U0 hs₁]
  abel

/-- **The tower element acts on the vacuum by the framing scalar `q²`.** -/
theorem jm_on_vacuum (hq : qi * q = 1) (hU₀ : U₀ * U₀ = (q + qi) • U₀)
    (hU₁ : U₁ * U₁ = (q + qi) • U₁)
    (hTL : U₀ * U₁ * U₀ = U₀) (hs₀ : s₀ = q • (1 : A) - U₀) (hs₁ : s₁ = q • (1 : A) - U₁) :
    s₁ * s₀ * s₀ * s₁ * U₀ = (q * q) • U₀ := by
  rw [show s₁ * s₀ * s₀ * s₁ * U₀ = s₁ * (s₀ * (s₀ * (s₁ * U₀))) by simp only [mul_assoc],
    s0s1_U0 hq hU₀ hTL hs₀ hs₁, mul_smul_comm, s0_U1U0 hTL hs₀, mul_smul_comm, mul_sub,
    mul_smul_comm, s1_U1U0 hU₁ hs₁, s1_U0 hs₁]
  linear_combination (norm := module) q • hq • (U₁ * U₀)

/-- **The covariant derivative on the vacuum is a scalar.** `D U₀ = q (q − q⁻¹) U₀`. -/
theorem covD_on_vacuum (hq : qi * q = 1) (hU₀ : U₀ * U₀ = (q + qi) • U₀)
    (hU₁ : U₁ * U₁ = (q + qi) • U₁)
    (hTL : U₀ * U₁ * U₀ = U₀) (hs₀ : s₀ = q • (1 : A) - U₀) (hs₁ : s₁ = q • (1 : A) - U₁) :
    (s₁ * s₀ * s₀ * s₁ - 1) * U₀ = (q * (q - qi)) • U₀ := by
  rw [sub_mul, one_mul, jm_on_vacuum hq hU₀ hU₁ hTL hs₀ hs₁]
  linear_combination (norm := module) hq • U₀

end TemperleyLieb

/-- Non-vacuity of the Temperley–Lieb hypotheses (one-dimensional witness over `ZMod 3`,
`q = q⁻¹ = 2`, `[2] = 1`, `U₀ = U₁ = 1`): the conclusions are not vacuous. -/
theorem tl_witness :
    ((2 : ZMod 3) * 2 = 1) ∧ ((1 : ZMod 3) * 1 = (2 + 2) * 1) ∧ ((1 : ZMod 3) * 1 * 1 = 1) := by
  decide

/-! ### Classical shadow on `X_H ≅ ℍ[R]` -/

section Shadow

variable {R : Type*} [CommRing R]

/-- Full right `SU(2)_R` letter `g_R (X₁ i + X₂ j + X₃ k)`. -/
def rightFull (gR X₁ X₂ X₃ : R) : ℍ[R] := ⟨0, gR * X₁, gR * X₂, gR * X₃⟩

theorem covWordGen_vacuum (L r : ℍ[R]) (φ : R) :
    covWordGen L r (φ : ℍ[R]) = (φ : ℍ[R]) * (L - r) := by
  unfold covWordGen
  rw [← coe_commutes φ L, mul_sub]

/-- **Masses come only from the axial difference `L − r`.** -/
theorem kinetic_vacuum_axial (L r : ℍ[R]) (φ : R) :
    normSq (covWordGen L r (φ : ℍ[R])) = φ ^ 2 * normSq (L - r) := by
  rw [covWordGen_vacuum, map_mul, normSq_coe]

/-- **The single-probe (diagonal) word kills the vacuum.** -/
theorem diagonal_word_kills_vacuum (P : ℍ[R]) (φ : R) :
    covWordGen P P (φ : ℍ[R]) = 0 := by
  rw [covWordGen_vacuum, sub_self, mul_zero]

theorem diagonal_kinetic_zero (P : ℍ[R]) (φ : R) :
    normSq (covWordGen P P (φ : ℍ[R])) = 0 := by
  rw [diagonal_word_kills_vacuum, map_zero]

/-- **No single-probe word is the electroweak word.** -/
theorem diagonal_ne_electroweak :
    covWord (1 : ℤ) 0 1 0 0 0 (1 : ℍ[ℤ]) ≠ 0 ∧ ∀ P : ℍ[ℤ], covWordGen P P (1 : ℍ[ℤ]) = 0 := by
  refine ⟨?_, fun P => by simpa using diagonal_word_kills_vacuum P (1 : ℤ)⟩
  intro h
  have := congrArg QuaternionAlgebra.imI h
  simp [covWord, covWordGen, leftLetter, rightLetter] at this

/-- Side-strand assignment, gauge on `V_L` only: all three `W` get the same mass, no `B`. -/
theorem sideStrand_left_only (g W₁ W₂ W₃ φ : R) :
    normSq (covWordGen (leftLetter g W₁ W₂ W₃) 0 (φ : ℍ[R])) =
      φ ^ 2 * (g ^ 2 * (W₁ ^ 2 + W₂ ^ 2 + W₃ ^ 2)) := by
  rw [kinetic_vacuum_axial, sub_zero]
  simp only [leftLetter, normSq_def']
  ring

/-- Side-strand assignment, gauge on `V_R` only: three right-handed fields `X₁, X₂, X₃`. -/
theorem sideStrand_right_full (gR X₁ X₂ X₃ φ : R) :
    normSq (covWordGen 0 (rightFull gR X₁ X₂ X₃) (φ : ℍ[R])) =
      φ ^ 2 * (gR ^ 2 * (X₁ ^ 2 + X₂ ^ 2 + X₃ ^ 2)) := by
  rw [kinetic_vacuum_axial, zero_sub, normSq_neg]
  simp only [rightFull, normSq_def']
  ring

/-- **A full right `SU(2)_R` letter mixes `W` with `W_R`.** -/
theorem fullRight_mixing (g W₁ W₂ W₃ gR X₁ X₂ X₃ φ : R) :
    normSq (covWordGen (leftLetter g W₁ W₂ W₃) (rightFull gR X₁ X₂ X₃) (φ : ℍ[R])) =
      φ ^ 2 * ((g * W₁ - gR * X₁) ^ 2 + (g * W₂ - gR * X₂) ^ 2 + (g * W₃ - gR * X₃) ^ 2) := by
  rw [kinetic_vacuum_axial]
  simp only [leftLetter, rightFull, normSq_def', re_sub, imI_sub, imJ_sub, imK_sub,
    re_sub, imI_sub, imJ_sub, imK_sub]
  ring

/-- Hypercharge `= T₃ᴿ` is the Cartan restriction `X₁ = X₂ = 0` of the right letter. -/
theorem cartan_restriction (gR X₃ g' B : R) (h : gR * X₃ = g' * B) :
    rightFull gR 0 0 X₃ = rightLetter g' B := by
  simp only [rightFull, rightLetter, mul_zero, h]

/-- **Single-probe reading (what the JM word gives at `q = 1`).** One probe letter `P`, carried by
the strand that passes round the whole cable `X_H`, acts on both factors. -/
class JMSingleProbe (R : Type*) [CommRing R] where
  P : ℍ[R]
  shadow : ℍ[R] → ℍ[R]
  shadow_eq : ∀ Φ, shadow Φ = P * Φ - Φ * P

theorem jmSingleProbe_massless [J : JMSingleProbe R] (φ : R) :
    normSq (J.shadow (φ : ℍ[R])) = 0 := by
  rw [J.shadow_eq]; exact diagonal_kinetic_zero J.P φ

/-- **The minimal extra premise (Conditional, no instance).** The classical shadow is a left
monodromy round `V_L` alone with an `su(2)` letter and a right monodromy round `V_R` alone with a
Cartan (hypercharge) letter. -/
class ChiralProbeSplit (R : Type*) [CommRing R] where
  g : R
  g' : R
  W₁ : R
  W₂ : R
  W₃ : R
  B : R
  shadow : ℍ[R] → ℍ[R]
  shadow_eq : ∀ Φ, shadow Φ = leftLetter g W₁ W₂ W₃ * Φ - Φ * rightLetter g' B

/-- Under `ChiralProbeSplit` the premise `HiggsCovariantWordCustodialShadow` holds: the shadow is
`covWord`, and the vertex words and `ρ = 1` of `HiggsGaugeVertexWordsCustodialRho` follow. -/
theorem shadow_of_chiralProbeSplit [C : ChiralProbeSplit R] (Φ : ℍ[R]) :
    C.shadow Φ = covWord C.g C.g' C.W₁ C.W₂ C.W₃ C.B Φ := by
  rw [C.shadow_eq]; rfl

theorem chiralProbeSplit_kinetic [C : ChiralProbeSplit R] (φ : R) :
    normSq (C.shadow (φ : ℍ[R])) = φ ^ 2 * gaugeMassForm C.g C.g' C.W₁ C.W₂ C.W₃ C.B := by
  rw [shadow_of_chiralProbeSplit, kinetic_word_on_vacuum]

end Shadow

end QOU.StandardModel.HiggsCovariantShadowObstruction
