/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Quaternion
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import QOU.StandardModel.HiggsCovariantShadowObstruction

/-!
# `ChiralProbeSplit`: derivation, reduction, independence

Bean `qou-huev`, audit `docs/audits/2026-12-25-chiral-probe-split.md`.

`HiggsCovariantShadowObstruction.ChiralProbeSplit` (Conditional, no instance) says that the
classical shadow of the Higgs covariant derivative on `X_H ≅ ℍ[R]` is
`Φ ↦ L Φ − Φ (g' B k)` with `L = g (W₁ i + W₂ j + W₃ k)`: an `su(2)` letter acting on the left
factor alone and a Cartan letter acting on the right factor alone. This file splits that premise
into what follows from structure the corpus already has, and what does not.

## Verdict (all statements over an arbitrary `[CommRing R]`; no placeholder proof, no axiom,
no matrix type, no fraction)

**Reduced.** `ChiralProbeSplit` is *equivalent* (`chiralProbeSplit_iff_realified`) to the
structure `RealifiedDoubletGauge`: two generators on `X_H = ℍ[R]`, read as the
realified Higgs doublet `H ∈ V` with complex structure `J = (· * k)` and `ε`-conjugation
`H ↦ H̃ = (· * j)`, such that

* (L) the `SU(2)_L` generator is `J`-linear, commutes with the `ε`-conjugation (the `sl₂` action
  preserves the volume form of `Λ² V ≅ 𝟙`) and is skew;
* (Y) the hypercharge generator commutes with every left multiplication (it commutes with
  `SU(2)_L`), is `J`-linear (a scalar on the complex doublet) and is skew.

From (L) and (Y) alone (and `2` cancellable) the generators are forced to be a left `su(2)` letter
and a right **Cartan** letter (`left_of_J_C_linear`, `right_of_left_linear`,
`commutes_k_cartan`). So the Cartan-only half of the premise is *derived*: it is the
complex structure of the doublet, `T₃ᴿ = J`, not an extra choice. The `ε`-conjugation does not
commute with a non-zero hypercharge (`hypercharge_breaks_eps`), the shadow of
`VevDoubletLoopClosure.eps_closure_hypercharge`.

**What is genuinely new is the gauge embedding**: that the gauge generators act on `X_H` as on
the realified doublet (left factor = weak index, right factor = the `(H̃, H)` label), and not by
the tensor (natural) action on `A ⊗ A*`. In the natural action a letter `P` on `A` acts on
`A*` by the contragredient, the word is the diagonal `P Φ − Φ P`, and

* `eval_invariant_iff_diagonal`: the evaluation `ε : X_H → 𝟙` (real part) is gauge-invariant
  iff the word is diagonal;
* `coev_invariant_iff_diagonal`: the coevaluation (vacuum `η = 1`) is gauge-invariant iff the
  word is diagonal;
* `invariant_vacuum_massless`, `natural_model_excludes_split`: if `η` or `ε` is a morphism for
  the gauge action, every gauge mass vanishes; so no letter of `ChiralProbeSplit` with a non-zero
  mass form is a natural action. `natural_hypercharge_zero`: a scalar hypercharge acts on
  `A ⊗ A*` by `y − y = 0`.

Two models of the same objects `(X_H, η, ε)`: the natural action (custodial diagonal only,
massless) and the realified-doublet action (`realified_witness`, masses non-zero). The core does
not fix which one is the gauge action: `ChiralProbeSplit` is independent of it, and it is
incompatible with reading the vacuum `η` as a morphism for the *gauge* group (it is a morphism
for the custodial diagonal only).

**Braid half.** `jm_factorisation`, `jm_first_order`: the cable Jucys–Murphy word factorises
exactly as (monodromy round strand 0) · (monodromy round strand 1), each a single-crossing loop
with `s² − 1 = h s`; its first-order part is the sum of the two loops. That split is derived from
the Hecke relation; what is not derived is that the two loops carry *independent* probe states.

**Mirror.** `star_covWordGen`: quaternion conjugation (the `V_L ↔ V_R` swap) exchanges the
left and right letters and preserves the kinetic word; which factor is called left is a
convention of the `N37` kind, and the central parity `(a_L, a_R) = (1, −1)` labels the factors
without attaching a probe to one of them.
-/

set_option autoImplicit false

namespace QOU.StandardModel.ChiralProbeSplitReduction

open Quaternion QOU.StandardModel.HiggsGaugeVertexWordsCustodialRho
open QOU.StandardModel.HiggsCovariantShadowObstruction

section Doublet

variable {R : Type*} [CommRing R]

/-- Quaternion unit `i`. -/
def qI : ℍ[R] := ⟨0, 1, 0, 0⟩
/-- Quaternion unit `j`; right multiplication by `j` is the `ε`-conjugation `H ↦ H̃`. -/
def qJ : ℍ[R] := ⟨0, 0, 1, 0⟩
/-- Quaternion unit `k`; right multiplication by `k` is the complex structure `J` of the doublet. -/
def qK : ℍ[R] := ⟨0, 0, 0, 1⟩

theorem qJ_mul_qK : (qJ : ℍ[R]) * qK = qI := by
  ext <;> simp [qI, qJ, qK]

/-- Real-basis decomposition of `X_H = ℍ[R]`. -/
theorem decomp (Φ : ℍ[R]) :
    Φ = Φ.re • (1 : ℍ[R]) + Φ.imI • qI + Φ.imJ • qJ + Φ.imK • qK := by
  ext <;> simp [qI, qJ, qK]

/-! ### (L): a `J`-linear, `ε`-commuting generator is a left letter -/

/-- **The `SU(2)_L` generator is left multiplication.** An `R`-linear map on the realified doublet
that commutes with the complex structure `J = (· * k)` and with the `ε`-conjugation `(· * j)` is
left multiplication by its value at `1`. -/
theorem left_of_J_C_linear (T : ℍ[R] → ℍ[R])
    (hadd : ∀ a b, T (a + b) = T a + T b) (hsmul : ∀ (c : R) a, T (c • a) = c • T a)
    (hJ : ∀ Φ, T (Φ * qK) = T Φ * qK) (hC : ∀ Φ, T (Φ * qJ) = T Φ * qJ) (Φ : ℍ[R]) :
    T Φ = T 1 * Φ := by
  have hK1 : T qK = T 1 * qK := by simpa using hJ 1
  have hJ1 : T qJ = T 1 * qJ := by simpa using hC 1
  have hI1 : T qI = T 1 * qI := by
    rw [← qJ_mul_qK, hJ, hJ1, mul_assoc]
  conv_lhs => rw [decomp Φ]
  conv_rhs => rw [decomp Φ]
  simp only [hadd, hsmul, hI1, hJ1, hK1, mul_add, mul_smul_comm, mul_one]

/-! ### (Y): a generator commuting with `SU(2)_L` and `J` is a right Cartan letter -/

/-- **Commuting with every left multiplication means right multiplication.** -/
theorem right_of_left_linear (T : ℍ[R] → ℍ[R]) (hL : ∀ x Φ, T (x * Φ) = x * T Φ)
    (Φ : ℍ[R]) : T Φ = Φ * T 1 := by
  simpa using hL Φ 1

/-- **`J`-linearity forces the Cartan direction.** If `r` commutes with `k` and `2` is
cancellable, then `r` has no `i` or `j` part. -/
theorem commutes_k_cartan (r : ℍ[R]) (h2 : ∀ x : R, 2 * x = 0 → x = 0)
    (hr : r * qK = qK * r) : r.imI = 0 ∧ r.imJ = 0 := by
  have hI := congrArg QuaternionAlgebra.imI hr
  have hJ := congrArg QuaternionAlgebra.imJ hr
  simp [qK] at hI hJ
  exact ⟨h2 _ (by linear_combination -hJ), h2 _ (by linear_combination hI)⟩

/-- **Hypercharge does not commute with the `ε`-conjugation.** A right Cartan letter `c k` that
also commutes with `j` vanishes (`2` cancellable): `U(1)_Y` is not inside the `ε`-preserving
group, the classical shadow of `VevDoubletLoopClosure.eps_closure_hypercharge`. -/
theorem hypercharge_breaks_eps (c : R) (h2 : ∀ x : R, 2 * x = 0 → x = 0)
    (h : c • qK * qJ = qJ * (c • qK : ℍ[R])) : c = 0 := by
  have hI := congrArg QuaternionAlgebra.imI h
  simp [qJ, qK] at hI
  exact h2 _ (by linear_combination -hI)

/-! ### The reduced premise and the equivalence -/

/-- **Reduced premise (Conditional, no instance).** The gauge generators act on `X_H = ℍ[R]` as on
the realified Higgs doublet: `TL` (one `SU(2)_L` configuration `g W·σ`) is `J`-linear,
`ε`-commuting and skew; `TY` (the hypercharge configuration `g' B Y`) commutes with `SU(2)_L`
(every left multiplication), is `J`-linear and skew. -/
structure RealifiedDoubletGauge (R : Type*) [CommRing R] where
  TL : ℍ[R] → ℍ[R]
  TY : ℍ[R] → ℍ[R]
  TL_add : ∀ a b, TL (a + b) = TL a + TL b
  TL_smul : ∀ (c : R) a, TL (c • a) = c • TL a
  TL_J : ∀ Φ, TL (Φ * qK) = TL Φ * qK
  TL_C : ∀ Φ, TL (Φ * qJ) = TL Φ * qJ
  TL_skew : (TL 1).re = 0
  TY_left : ∀ x Φ, TY (x * Φ) = x * TY Φ
  TY_J : ∀ Φ, TY (Φ * qK) = TY Φ * qK
  TY_skew : (TY 1).re = 0

variable (h2 : ∀ x : R, 2 * x = 0 → x = 0)

/-- The left value is an `su(2)` letter. -/
theorem RealifiedDoubletGauge.left_letter (G : RealifiedDoubletGauge R) :
    G.TL 1 = leftLetter 1 (G.TL 1).imI (G.TL 1).imJ (G.TL 1).imK := by
  ext <;> simp [leftLetter, G.TL_skew]

include h2 in
/-- The right value is a Cartan letter `g' B k`. -/
theorem RealifiedDoubletGauge.right_letter (G : RealifiedDoubletGauge R) :
    G.TY 1 = rightLetter 1 (G.TY 1).imK := by
  have hc : G.TY 1 * qK = qK * G.TY 1 := by
    have e := G.TY_J 1
    rw [one_mul, right_of_left_linear G.TY G.TY_left qK] at e
    exact e.symm
  obtain ⟨hI, hJ⟩ := commutes_k_cartan (G.TY 1) h2 hc
  ext <;> simp [rightLetter, G.TY_skew, hI, hJ]

include h2 in
/-- **The reduced premise gives `ChiralProbeSplit`'s word.** -/
theorem RealifiedDoubletGauge.word_eq (G : RealifiedDoubletGauge R) (Φ : ℍ[R]) :
    G.TL Φ - G.TY Φ =
      covWord 1 1 (G.TL 1).imI (G.TL 1).imJ (G.TL 1).imK (G.TY 1).imK Φ := by
  rw [left_of_J_C_linear G.TL G.TL_add G.TL_smul G.TL_J G.TL_C Φ, right_of_left_linear G.TY G.TY_left Φ,
    G.left_letter, G.right_letter h2]
  simp only [covWord, covWordGen, leftLetter, rightLetter, one_mul]

/-- `ChiralProbeSplit` built from the reduced premise. -/
def RealifiedDoubletGauge.toChiralProbeSplit (G : RealifiedDoubletGauge R) : ChiralProbeSplit R where
  g := 1
  g' := 1
  W₁ := (G.TL 1).imI
  W₂ := (G.TL 1).imJ
  W₃ := (G.TL 1).imK
  B := (G.TY 1).imK
  shadow := fun Φ => G.TL Φ - G.TY Φ
  shadow_eq := fun Φ => G.word_eq h2 Φ

/-- `rightLetter` commutes with `k`. -/
theorem rightLetter_comm_qK (g' B : R) : rightLetter g' B * qK = qK * rightLetter g' B := by
  ext <;> simp [rightLetter, qK]

/-- Conversely, the letters of any `ChiralProbeSplit` satisfy the reduced premise. -/
def ofChiralProbeSplit (C : ChiralProbeSplit R) : RealifiedDoubletGauge R where
  TL := fun Φ => leftLetter C.g C.W₁ C.W₂ C.W₃ * Φ
  TY := fun Φ => Φ * rightLetter C.g' C.B
  TL_add := fun a b => mul_add _ a b
  TL_smul := fun c a => mul_smul_comm c _ a
  TL_J := fun Φ => by simp [mul_assoc]
  TL_C := fun Φ => by simp [mul_assoc]
  TL_skew := by simp [leftLetter]
  TY_left := fun x Φ => by simp [mul_assoc]
  TY_J := fun Φ => by simp [mul_assoc, rightLetter_comm_qK]
  TY_skew := by simp [rightLetter]

include h2 in
/-- **Equivalence.** `ChiralProbeSplit`'s word is the word of a `RealifiedDoubletGauge`, and every
`RealifiedDoubletGauge` word is a `ChiralProbeSplit` word. -/
theorem chiralProbeSplit_iff_realified (C : ChiralProbeSplit R) (Φ : ℍ[R]) :
    (ofChiralProbeSplit C).TL Φ - (ofChiralProbeSplit C).TY Φ = C.shadow Φ ∧
    ∀ G : RealifiedDoubletGauge R, (G.toChiralProbeSplit h2).shadow Φ = G.TL Φ - G.TY Φ := by
  refine ⟨?_, fun G => rfl⟩
  rw [C.shadow_eq]
  simp [ofChiralProbeSplit]

/-- Non-vacuity: an integer realified-doublet gauge action with non-zero masses. -/
def realifiedWitness : RealifiedDoubletGauge ℤ :=
  ofChiralProbeSplit
    { g := 1, g' := 1, W₁ := 1, W₂ := 0, W₃ := 0, B := 1
      shadow := fun Φ => leftLetter 1 1 0 0 * Φ - Φ * rightLetter 1 1
      shadow_eq := fun _ => rfl }

theorem realified_witness :
    normSq (realifiedWitness.TL 1 - realifiedWitness.TY 1) = 2 := by
  simp [realifiedWitness, ofChiralProbeSplit, leftLetter, rightLetter, normSq_def']

end Doublet

/-! ### Independence: the natural (tensor) action on `A ⊗ A*` is diagonal and massless -/

section Natural

variable {R : Type*} [CommRing R]

/-- **The coevaluation is gauge-invariant iff the word is diagonal.** -/
theorem coev_invariant_iff_diagonal (L r : ℍ[R]) : covWordGen L r 1 = 0 ↔ r = L := by
  simp only [covWordGen, mul_one, one_mul, sub_eq_zero]
  exact eq_comm

/-- **The evaluation is gauge-invariant iff the word is diagonal.** `ε : X_H → 𝟙` is the real part
(the trace pairing of `A ⊗ A*`); it is annihilated by the word for every `Φ` iff `r = L`. -/
theorem eval_invariant_iff_diagonal (L r : ℍ[R]) :
    (∀ Φ, (covWordGen L r Φ).re = 0) ↔ r = L := by
  constructor
  · intro h
    have h1 := h 1
    have hi := h qI
    have hj := h qJ
    have hk := h qK
    simp [covWordGen, qI, qJ, qK] at h1 hi hj hk
    ext
    · linear_combination -h1
    · linear_combination hi
    · linear_combination hj
    · linear_combination hk
  · rintro rfl Φ
    simp only [covWordGen, re_sub, re_mul]
    ring

/-- **A gauge-invariant vacuum is massless.** If the coevaluation `η = 1` is a morphism for the
gauge action (annihilated by the word), the kinetic word on every vacuum `φ · 1` is zero. -/
theorem invariant_vacuum_massless (L r : ℍ[R]) (h : covWordGen L r 1 = 0) (φ : R) :
    normSq (covWordGen L r (φ : ℍ[R])) = 0 := by
  rw [(coev_invariant_iff_diagonal L r).mp h]
  exact diagonal_kinetic_zero L φ

/-- **The natural model excludes the split.** If the evaluation is a morphism for the gauge
action, the mass form of the electroweak letters vanishes; so a `ChiralProbeSplit` word with a
non-zero mass form is never a natural (tensor) action on `A ⊗ A*`. -/
theorem natural_model_excludes_split (g g' W₁ W₂ W₃ B : R)
    (h : ∀ Φ, (covWord g g' W₁ W₂ W₃ B Φ).re = 0) : gaugeMassForm g g' W₁ W₂ W₃ B = 0 := by
  have e := (eval_invariant_iff_diagonal _ _).mp h
  have e1 := congrArg QuaternionAlgebra.imI e
  have e2 := congrArg QuaternionAlgebra.imJ e
  have e3 := congrArg QuaternionAlgebra.imK e
  simp only [rightLetter, leftLetter] at e1 e2 e3
  simp only [gaugeMassForm]
  linear_combination (-(g * W₁)) * e1 + (-(g * W₂)) * e2 + (g' * B - g * W₃) * e3

/-- **Hypercharge acts trivially on `A ⊗ A*`.** A scalar charge `y` on `A` acts on `A*` by `−y`;
the natural word is `y Φ − Φ y = 0`. -/
theorem natural_hypercharge_zero (y : R) (Φ : ℍ[R]) : covWordGen (y : ℍ[R]) (y : ℍ[R]) Φ = 0 := by
  simp only [covWordGen, coe_commutes, sub_self]

/-- Integer witness of independence: the realified witness does not annihilate the vacuum, the
natural word does. -/
theorem independence_witness :
    covWordGen (leftLetter (1 : ℤ) 1 0 0) (rightLetter 1 1) 1 ≠ 0 ∧
    ∀ P : ℍ[ℤ], covWordGen P P 1 = 0 := by
  refine ⟨?_, fun P => by simp [covWordGen]⟩
  intro h
  have := congrArg QuaternionAlgebra.imI h
  simp [covWordGen, leftLetter, rightLetter] at this

/-! ### Mirror: the `V_L ↔ V_R` swap -/

/-- **Conjugation exchanges the two factors.** -/
theorem star_covWordGen (L r Φ : ℍ[R]) :
    star (covWordGen L r Φ) = -covWordGen (star r) (star L) (star Φ) := by
  simp only [covWordGen, star_sub, star_mul]
  abel

theorem star_covWordGen_normSq (L r Φ : ℍ[R]) :
    normSq (covWordGen (star r) (star L) (star Φ)) = normSq (covWordGen L r Φ) := by
  rw [← normSq_neg, ← star_covWordGen, normSq_star]

end Natural

/-! ### Braid half: the cable JM word is the ordered product of two single-crossing loops -/

section Braid

variable {S A : Type*} [CommRing S] [Ring A] [Algebra S A]

/-- **Single-crossing loop.** The Hecke relation `s² = 1 + h s` is `s² − 1 = h s`. -/
theorem single_crossing_loop (h : S) (s : A) (hs : s * s = 1 + h • s) : s * s - 1 = h • s := by
  rw [hs]; abel

/-- **Loop round strand 0 alone** (`s₁ s₀² s₁⁻¹`, probe at position 2): `− 1 = h s₁ s₀ s₁⁻¹`. -/
theorem loop_round_strand0 (h : S) (s₀ s₁ s₁i : A) (hs₀ : s₀ * s₀ = 1 + h • s₀)
    (hinv : s₁ * s₁i = 1) : s₁ * (s₀ * s₀) * s₁i - 1 = h • (s₁ * s₀ * s₁i) := by
  rw [hs₀, mul_add, mul_one, add_mul, hinv, mul_smul_comm, smul_mul_assoc]
  abel

/-- **Factorisation.** The cable word `s₁ s₀² s₁` is the ordered product of the loop round
strand 0 and the loop round strand 1 (`s₁²`). The order is kept; the factors are not assumed to
commute. -/
theorem jm_factorisation (s₀ s₁ s₁i : A) (hinv : s₁i * s₁ = 1) :
    s₁ * s₀ * s₀ * s₁ = (s₁ * (s₀ * s₀) * s₁i) * (s₁ * s₁) := by
  calc s₁ * s₀ * s₀ * s₁ = s₁ * (s₀ * s₀) * (s₁i * s₁) * s₁ := by
        rw [hinv, mul_one]; simp only [mul_assoc]
    _ = (s₁ * (s₀ * s₀) * s₁i) * (s₁ * s₁) := by simp only [mul_assoc]

/-- **First order.** `s₁ s₀² s₁ − 1 = h (s₁ s₀ s₁⁻¹ + s₁) + h² s₁ s₀`: the linear part is the sum of
the two single-crossing loops, carried by the same probe strand. -/
theorem jm_first_order (h : S) (s₀ s₁ s₁i : A) (hs₀ : s₀ * s₀ = 1 + h • s₀)
    (hs₁ : s₁ * s₁ = 1 + h • s₁) (hinv : s₁i * s₁ = 1) :
    s₁ * s₀ * s₀ * s₁ - 1 = h • (s₁ * s₀ * s₁i + s₁) + (h * h) • (s₁ * s₀) := by
  have hsplit : s₁ = s₁i + h • (1 : A) := by
    calc s₁ = s₁i * (s₁ * s₁) := by rw [← mul_assoc, hinv, one_mul]
      _ = s₁i + h • (s₁i * s₁) := by rw [hs₁, mul_add, mul_one, mul_smul_comm]
      _ = s₁i + h • (1 : A) := by rw [hinv]
  have e1 : s₁ * s₀ * s₀ * s₁ = s₁ * s₁ + h • (s₁ * s₀ * s₁) := by
    rw [mul_assoc s₁ s₀ s₀, hs₀, mul_add, mul_one, mul_smul_comm, add_mul, smul_mul_assoc]
  have e2 : s₁ * s₀ * s₁ = s₁ * s₀ * s₁i + h • (s₁ * s₀) := by
    calc s₁ * s₀ * s₁ = s₁ * s₀ * (s₁i + h • (1 : A)) := by rw [← hsplit]
      _ = s₁ * s₀ * s₁i + h • (s₁ * s₀) := by rw [mul_add, mul_smul_comm, mul_one]
  rw [e1, e2, hs₁, smul_add, smul_smul]
  module

end Braid

end QOU.StandardModel.ChiralProbeSplitReduction
