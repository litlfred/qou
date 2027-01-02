/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Quaternion
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing

/-!
# The Higgs gauge embedding against axioms S0–S2: two objects from one set of strands

Audit `docs/audits/2027-01-01-gauge-embedding-vs-s-axioms.md`. Research file, Mathlib only; it restates the
interface of `QOU/StandardModel/HiggsGaugeEmbeddingPremise.lean` (branch
`claude/gauge-embedding-premise-2026-12-25`) so that it builds on its own.

**Question.** Do S0–S2 of `def:standard-model` force the gauge embedding (PR 19567, row "N71" there)?

**What S0 supplies at the classical shadow.** The Higgs doublet is a charged strand `V_y = V ⊗ L^{⊗ y}`.
Realified on `ℍ[R]`, S0 gives its gauge action: an `su(2)` letter `ℓ` acts by `strandL ℓ Φ = ℓ Φ`, the
hypercharge field `b` by `strandY b Φ = Φ (b k)` (`k` is the complex structure). The pairing of `Λ² V ≅ 𝟙`
makes both skew (`strandL_skew`, `strandY_skew`), and its conjugation `Φ ↦ Φ j` sends `V_y` to
`V_{-y} ≅ V_y^*`: it commutes with the letters and reverses hypercharge (`tilde_strandL`, `tilde_strandY`).

**Two objects built from the same strands.** Both exist in any model of S0, and both carry the same
vacuum point `η = 1`, the same copoint and the same custodial conjugation:

* the tensor object `V_y ⊗ V_y^*`, the `X_H := A ⊗ A*` of `def:higgs-bidoublet-vacuum`, acting on the
  left multiplications `Lmul Φ` by commutators. This is `naturalAction` (`tensor_strandL`,
  `tensor_strandY`): the hypercharge of `V_y` cancels against that of `V_y^*` for every `y`;
* the restriction of scalars `Res V_y` (complexified: `V_y ⊕ V_y^*`, the pair `(H̃, H)`). This is
  `realifiedAction`, with the strand's own action (`realified_is_strand`).

The gauge embedding holds for the second and fails for the first (`restriction_gaugeEmbedding`,
`tensor_not_gaugeEmbedding`). So S0 gives the action on *every* object and cannot choose between
them; S1 and S2 speak only of the matter object `𝓜`. What is left is which object `X_H` is
(`s0_data_gives_both_objects`).

All statements hold over any `[CommRing R]` unless `ℤ` is named. No placeholder proof, no axiom,
no matrix type, no bundled linear map, no fraction, no measured value, no `classical`.
Quaternion products keep their order.
-/

set_option autoImplicit false

namespace QOU.StandardModel.GaugeEmbeddingVsSAxioms

open Quaternion

variable {R : Type*} [CommRing R]

/-! ### Letters -/

/-- The quaternion unit `i`. -/
def qI : ℍ[R] := ⟨0, 1, 0, 0⟩
/-- The quaternion unit `j`. -/
def qJ : ℍ[R] := ⟨0, 0, 1, 0⟩
/-- The quaternion unit `k`. -/
def qK : ℍ[R] := ⟨0, 0, 0, 1⟩

/-- Hypercharge letter `b k`. -/
def yLetter (b : R) : ℍ[R] := ⟨0, 0, 0, b⟩

theorem yLetter_add (b b' : R) : yLetter (b + b') = yLetter b + yLetter b' := by
  ext <;> simp [yLetter]

theorem yLetter_neg (b : R) : yLetter (-b) = -yLetter b := by
  ext <;> simp [yLetter]

theorem yLetter_comm_qK (b : R) : yLetter b * qK = qK * yLetter b := by
  ext <;> simp [yLetter, qK]

/-! ### What S0 gives: the charged Higgs strand `V_y`, realified -/

/-- S0: an `su(2)` letter acts on the realified doublet `V_y` by left multiplication. -/
def strandL (ℓ Φ : ℍ[R]) : ℍ[R] := ℓ * Φ

/-- S0 with `L^{⊗ y}`: the hypercharge field `b` acts by right multiplication by `b k`. -/
def strandY (b : R) (Φ : ℍ[R]) : ℍ[R] := Φ * yLetter b

/-- The pairing of `Λ² V ≅ 𝟙` is invariant: an imaginary letter is skew. -/
theorem strandL_skew (ℓ : ℍ[R]) (hℓ : ℓ.re = 0) (Φ : ℍ[R]) : (star Φ * strandL ℓ Φ).re = 0 := by
  obtain ⟨l0, l1, l2, l3⟩ := ℓ
  obtain ⟨a, b, c, d⟩ := Φ
  simp only at hℓ
  subst hℓ
  simp only [strandL, re_mul, imI_mul, imJ_mul, imK_mul, re_star, imI_star, imJ_star, imK_star]
  ring

/-- … and so is hypercharge. -/
theorem strandY_skew (b : R) (Φ : ℍ[R]) : (star Φ * strandY b Φ).re = 0 := by
  obtain ⟨a, b', c, d⟩ := Φ
  simp only [strandY, yLetter, re_mul, imI_mul, imJ_mul, imK_mul, re_star, imI_star, imJ_star,
    imK_star]
  ring

/-- The conjugation `H ↦ H̃ = H j` of `Λ² V ≅ 𝟙` commutes with the `su(2)` letters. -/
theorem tilde_strandL (ℓ Φ : ℍ[R]) : strandL ℓ (Φ * qJ) = strandL ℓ Φ * qJ :=
  (mul_assoc ℓ Φ qJ).symm

/-- … and reverses hypercharge: `H̃` lies in `V_{-y} ≅ V_y^*`. -/
theorem tilde_strandY (b : R) (Φ : ℍ[R]) : strandY b (Φ * qJ) = strandY (-b) Φ * qJ := by
  simp only [strandY, mul_assoc]
  congr 1
  ext <;> simp [yLetter, qJ]

/-! ### The interface of the PR (restated) -/

/-- An electroweak gauge action on the Higgs object `X_H = ℍ[R]` (as in
`HiggsGaugeEmbeddingPremise.HiggsGaugeAction`). -/
structure HiggsGaugeAction (R : Type*) [CommRing R] where
  TL : ℍ[R] → ℍ[R] → ℍ[R]
  TY : R → ℍ[R] → ℍ[R]
  TL_add : ∀ ℓ a b, TL ℓ (a + b) = TL ℓ a + TL ℓ b
  TL_smul : ∀ ℓ (c : R) a, TL ℓ (c • a) = c • TL ℓ a
  TL_letter_add : ∀ ℓ m Φ, TL (ℓ + m) Φ = TL ℓ Φ + TL m Φ
  TY_add : ∀ b Φ Ψ, TY b (Φ + Ψ) = TY b Φ + TY b Ψ
  TY_smul : ∀ b (c : R) Φ, TY b (c • Φ) = c • TY b Φ
  TY_field_add : ∀ b b' Φ, TY (b + b') Φ = TY b Φ + TY b' Φ
  TL_bracket : ∀ ℓ m Φ, TL ℓ (TL m Φ) - TL m (TL ℓ Φ) = TL (ℓ * m - m * ℓ) Φ
  TY_comm : ∀ ℓ b Φ, TL ℓ (TY b Φ) = TY b (TL ℓ Φ)
  TL_skew : ∀ ℓ : ℍ[R], ℓ.re = 0 → ∀ Φ, (star Φ * TL ℓ Φ).re = 0
  TY_skew : ∀ b Φ, (star Φ * TY b Φ).re = 0
  TL_custodial : ∀ u ℓ Φ : ℍ[R], normSq u = 1 →
    u * TL ℓ Φ * star u = TL (u * ℓ * star u) (u * Φ * star u)

/-- The covariant word `D Φ = TL ℓ Φ − TY b Φ`. -/
def word (A : HiggsGaugeAction R) (ℓ : ℍ[R]) (b : R) (Φ : ℍ[R]) : ℍ[R] := A.TL ℓ Φ - A.TY b Φ

/-- Shared vacuum point `η = φ · 1`. -/
def vacuum (φ : R) : ℍ[R] := (φ : ℍ[R])

/-- Shared copoint `ε = tr = 2 re`. -/
def copoint (Φ : ℍ[R]) : R := 2 * Φ.re

theorem copoint_vacuum : copoint (vacuum (1 : R)) = 2 := by
  simp [copoint, vacuum]

/-- `star u * u = 1` for a unit quaternion. -/
theorem star_mul_unit (u : ℍ[R]) (hu : normSq u = 1) : star u * u = 1 := by
  rw [star_mul_self, hu, coe_one]

/-- The shared vacuum is fixed by the custodial conjugation. -/
theorem vacuum_custodial (u : ℍ[R]) (hu : normSq u = 1) (φ : R) :
    u * vacuum φ * star u = vacuum φ := by
  have h : u * star u = 1 := by rw [self_mul_star, hu, coe_one]
  simp only [vacuum]
  rw [← coe_commutes, mul_assoc, h, mul_one]

/-! ### Object 1: the tensor object `V_y ⊗ V_y^*` -/

/-- The left multiplication `L_Φ : V_y → V_y`; `Φ ↦ L_Φ` places `X_H` inside `End V_y = V_y ⊗ V_y^*`. -/
def Lmul (Φ : ℍ[R]) : ℍ[R] → ℍ[R] := fun v => Φ * v

theorem Lmul_one (Φ : ℍ[R]) : Lmul Φ 1 = Φ := mul_one Φ

/-- The action of a generator `T` of `V_y` on `V_y ⊗ V_y^*`: `X ↦ T ∘ X − X ∘ T`. -/
def tensorAct (T X : ℍ[R] → ℍ[R]) : ℍ[R] → ℍ[R] := fun v => T (X v) - X (T v)

/-- **Natural action** (the PR's `naturalAction`). -/
def naturalAction : HiggsGaugeAction R where
  TL := fun ℓ Φ => ℓ * Φ - Φ * ℓ
  TY := fun _ _ => 0
  TL_add := fun ℓ a b => by noncomm_ring
  TL_smul := fun ℓ c a => by rw [mul_smul_comm, smul_mul_assoc, smul_sub]
  TL_letter_add := fun ℓ m Φ => by noncomm_ring
  TY_add := fun _ _ _ => by simp
  TY_smul := fun _ _ _ => by simp
  TY_field_add := fun _ _ _ => by simp
  TL_bracket := fun ℓ m Φ => by noncomm_ring
  TY_comm := fun ℓ _ Φ => by simp
  TL_skew := fun ℓ hℓ Φ => by
    obtain ⟨l0, l1, l2, l3⟩ := ℓ
    obtain ⟨a, b, c, d⟩ := Φ
    simp only at hℓ
    subst hℓ
    simp only [re_mul, re_sub, imI_mul, imJ_mul, imK_mul, imI_sub, imJ_sub, imK_sub,
      re_star, imI_star, imJ_star, imK_star]
    ring
  TY_skew := fun _ _ => by simp
  TL_custodial := fun u ℓ Φ hu => by
    have h := star_mul_unit u hu
    calc u * (ℓ * Φ - Φ * ℓ) * star u
        = u * ℓ * (star u * u) * Φ * star u - u * Φ * (star u * u) * ℓ * star u := by
          rw [h]; noncomm_ring
      _ = (u * ℓ * star u) * (u * Φ * star u) - (u * Φ * star u) * (u * ℓ * star u) := by
          noncomm_ring

/-- **The tensor object carries the natural `su(2)` action**: S0's letter on `V_y ⊗ V_y^*`. -/
theorem tensor_strandL (ℓ Φ : ℍ[R]) :
    tensorAct (strandL ℓ) (Lmul Φ) = Lmul ((naturalAction : HiggsGaugeAction R).TL ℓ Φ) := by
  funext v
  simp only [tensorAct, strandL, Lmul, naturalAction]
  noncomm_ring

/-- **On the tensor object the hypercharge cancels**, whatever `y`: the `y` of `V_y` and the `−y` of
`V_y^*` add to zero. -/
theorem tensor_strandY (b : R) (Φ : ℍ[R]) :
    tensorAct (strandY b) (Lmul Φ) = Lmul ((naturalAction : HiggsGaugeAction R).TY b Φ) := by
  funext v
  simp only [tensorAct, strandY, Lmul, naturalAction, zero_mul, mul_assoc, sub_self]

/-! ### Object 2: the restriction of scalars `Res V_y` -/

/-- **Realified action** (the PR's `realifiedAction`). -/
def realifiedAction : HiggsGaugeAction R where
  TL := strandL
  TY := strandY
  TL_add := fun ℓ a b => mul_add ℓ a b
  TL_smul := fun ℓ c a => mul_smul_comm c ℓ a
  TL_letter_add := fun ℓ m Φ => add_mul ℓ m Φ
  TY_add := fun b Φ Ψ => add_mul Φ Ψ _
  TY_smul := fun b c Φ => smul_mul_assoc c Φ _
  TY_field_add := fun b b' Φ => by simp only [strandY, yLetter_add, mul_add]
  TL_bracket := fun ℓ m Φ => by simp only [strandL]; noncomm_ring
  TY_comm := fun ℓ b Φ => (mul_assoc ℓ Φ _).symm
  TL_skew := strandL_skew
  TY_skew := strandY_skew
  TL_custodial := fun u ℓ Φ hu => by
    have h := star_mul_unit u hu
    simp only [strandL]
    calc u * (ℓ * Φ) * star u = u * ℓ * (star u * u) * Φ * star u := by rw [h]; noncomm_ring
      _ = u * ℓ * star u * (u * Φ * star u) := by noncomm_ring

/-- **The restriction of scalars carries the strand's own action.** -/
theorem realified_is_strand :
    (realifiedAction : HiggsGaugeAction R).TL = strandL ∧
      (realifiedAction : HiggsGaugeAction R).TY = strandY := ⟨rfl, rfl⟩

/-! ### The premise and the two objects -/

/-- **Gauge embedding (symmetry-condition form)**, as in the PR. -/
def GaugeEmbedding (A : HiggsGaugeAction R) : Prop :=
  (∀ ℓ Φ, A.TL ℓ (Φ * qK) = A.TL ℓ Φ * qK) ∧ (∀ ℓ Φ, A.TL ℓ (Φ * qJ) = A.TL ℓ Φ * qJ) ∧
  (∀ b x Φ, A.TY b (x * Φ) = x * A.TY b Φ) ∧ (∀ b Φ, A.TY b (Φ * qK) = A.TY b Φ * qK)

/-- `X_H` is the restriction of scalars of the Higgs strand: its action is the strand's. -/
def XHIsRestriction (A : HiggsGaugeAction R) : Prop := A.TL = strandL ∧ A.TY = strandY

/-- `X_H` is the tensor object `V_y ⊗ V_y^*`: through `Φ ↦ L_Φ` its action is S0's action on the tensor. -/
def XHIsTensor (A : HiggsGaugeAction R) : Prop :=
  (∀ ℓ Φ, Lmul (A.TL ℓ Φ) = tensorAct (strandL ℓ) (Lmul Φ)) ∧
  (∀ b Φ, Lmul (A.TY b Φ) = tensorAct (strandY b) (Lmul Φ))

theorem realified_isRestriction : XHIsRestriction (realifiedAction : HiggsGaugeAction R) :=
  realified_is_strand

theorem natural_isTensor : XHIsTensor (naturalAction : HiggsGaugeAction R) :=
  ⟨fun ℓ Φ => (tensor_strandL ℓ Φ).symm, fun b Φ => (tensor_strandY b Φ).symm⟩

/-- An action whose `X_H` is the tensor object is the natural action. -/
theorem isTensor_eq_natural (A : HiggsGaugeAction R) (h : XHIsTensor A) :
    A.TL = (naturalAction : HiggsGaugeAction R).TL ∧ A.TY = (naturalAction : HiggsGaugeAction R).TY := by
  refine ⟨funext fun ℓ => funext fun Φ => ?_, funext fun b => funext fun Φ => ?_⟩
  · have e := congrFun (h.1 ℓ Φ) 1
    rw [tensor_strandL] at e
    simpa only [Lmul_one] using e
  · have e := congrFun (h.2 b Φ) 1
    rw [tensor_strandY] at e
    simpa only [Lmul_one] using e

/-- **The reduced statement gives the premise.** If `X_H` is the restriction of scalars, the gauge
embedding holds. -/
theorem restriction_gaugeEmbedding (A : HiggsGaugeAction R) (h : XHIsRestriction A) :
    GaugeEmbedding A := by
  obtain ⟨hL, hY⟩ := h
  refine ⟨fun ℓ Φ => ?_, fun ℓ Φ => ?_, fun b x Φ => ?_, fun b Φ => ?_⟩
  · rw [hL]; exact (mul_assoc ℓ Φ qK).symm
  · rw [hL]; exact (mul_assoc ℓ Φ qJ).symm
  · rw [hY]; exact mul_assoc x Φ _
  · rw [hY]
    change Φ * qK * yLetter b = Φ * yLetter b * qK
    rw [mul_assoc, ← yLetter_comm_qK, mul_assoc]

/-- **The other object refutes it.** If `X_H` is the tensor object, the gauge embedding fails (over `ℤ`):
`[i, k] = −2 j ≠ 0 = [i, 1] k`. -/
theorem tensor_not_gaugeEmbedding (A : HiggsGaugeAction ℤ) (h : XHIsTensor A) :
    ¬ GaugeEmbedding A := by
  rintro ⟨hK, -, -, -⟩
  obtain ⟨hL, -⟩ := isTensor_eq_natural A h
  have e := congrArg QuaternionAlgebra.imJ (hK qI 1)
  rw [hL] at e
  simp [naturalAction, qI, qK] at e

/-- The tensor object is massless: `η` is a gauge morphism there. -/
theorem tensor_massless (ℓ : ℍ[R]) (b φ : R) :
    word (naturalAction : HiggsGaugeAction R) ℓ b (vacuum φ) = 0 := by
  simp only [word, naturalAction, vacuum, coe_commutes, sub_self]

/-- The restriction of scalars is not: the letter `i` moves `η = 1`. -/
theorem restriction_not_massless :
    word (realifiedAction : HiggsGaugeAction ℤ) qI 0 (vacuum 1) = qI := by
  ext <;> simp [word, realifiedAction, strandL, strandY, yLetter, vacuum, qI]

/-- **S0's strand data give both objects, and they decide the premise oppositely** (over `ℤ`). The same
letters `strandL`, `strandY`, with the same pairing, conjugation `H ↦ H̃`, vacuum and copoint, act on
the tensor object as `naturalAction` and on the restriction of scalars as `realifiedAction`; both
are terms of the interface; the premise holds for the second and fails for the first. -/
theorem s0_data_gives_both_objects :
    XHIsTensor (naturalAction : HiggsGaugeAction ℤ) ∧
    XHIsRestriction (realifiedAction : HiggsGaugeAction ℤ) ∧
    (∀ (b : ℤ) (Φ : ℍ[ℤ]), strandY b (Φ * qJ) = strandY (-b) Φ * qJ) ∧
    GaugeEmbedding (realifiedAction : HiggsGaugeAction ℤ) ∧
    ¬ GaugeEmbedding (naturalAction : HiggsGaugeAction ℤ) ∧
    (∀ (ℓ : ℍ[ℤ]) (b φ : ℤ), word naturalAction ℓ b (vacuum φ) = 0) ∧
    word (realifiedAction : HiggsGaugeAction ℤ) qI 0 (vacuum 1) ≠ 0 := by
  refine ⟨natural_isTensor, realified_isRestriction, tilde_strandY,
    restriction_gaugeEmbedding _ realified_isRestriction,
    tensor_not_gaugeEmbedding _ natural_isTensor, tensor_massless, ?_⟩
  rw [restriction_not_massless]
  intro h
  have := congrArg QuaternionAlgebra.imI h
  simp [qI] at this

end QOU.StandardModel.GaugeEmbeddingVsSAxioms
