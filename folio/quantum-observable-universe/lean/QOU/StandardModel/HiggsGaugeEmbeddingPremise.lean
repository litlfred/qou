/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Quaternion
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import QOU.StandardModel.ChiralProbeSplitReduction

/-!
# The gauge-embedding premise of `ρ = 1`: two models of one interface, and its single named input

Bean `qou-huev`, audit `docs/audits/2026-12-25-gauge-embedding-premise.md`. Builds on
`ChiralProbeSplitReduction` (branch `claude/chiral-probe-split-2026-12-25`, copied here), which
showed that `ChiralProbeSplit` is equivalent to `RealifiedDoubletGauge`: the gauge generators act
on `X_H` as on the realified Higgs doublet, not by the natural tensor action on `A ⊗ A*`.

## Task 1: one interface, two models, independence

`HiggsGaugeAction R` is an action of the electroweak gauge letters on the *shared* Higgs object
`X_H = ℍ[R]` (the real form of `End V` at the classical shadow): an `su(2)_L` letter `ℓ`
(an imaginary quaternion `g W·σ`) acts by `TL ℓ`, the hypercharge field `b = g' B` acts by `TY b`.
Its fields are the axioms that the core states for every gauge action:

* `TL`, `TY` are additive and `R`-homogeneous (plain maps with additivity and homogeneity fields), additive in the letter;
* `su(2)_L` bracket: `[TL ℓ, TL m] = TL [ℓ, m]`; hypercharge commutes with `su(2)_L`;
* invariance of the pivotal pairing `ε_L ⊗ ε_R` (the determinant form `normSq`): both generators
  are skew, `re (Φ⋆ · T Φ) = 0`;
* custodial covariance of `su(2)_L`: `u (TL ℓ Φ) u⋆ = TL (u ℓ u⋆) (u Φ u⋆)` for unit `u`.

The vacuum `η = φ · 1`, the copoint `ε = 2 re` (trace pairing), its closure `ε ∘ η = 2 = [2]_1`,
the `ε_L ⊗ ε_R` closure `2 normSq` and the custodial `SU(2)_V`-invariance of `η` are *shared*
definitions, the same for every action (`copoint_vacuum`, `epsLR_vacuum`,
`vacuum_custodial_invariant`).

Two terms of the interface:

* `naturalAction`: the tensor action on `A ⊗ A*` (`TL ℓ Φ = ℓ Φ − Φ ℓ`, hypercharge `y − y = 0`).
  Every gauge mass vanishes (`naturalAction_massless`); `η` and `ε` are gauge morphisms.
* `realifiedAction`: the action on the realified doublet (`TL ℓ Φ = ℓ Φ`, `TY b Φ = Φ (b k)`).
  The word is the electroweak `covWord` (`realified_word_eq_covWord`), the kinetic word on the
  vacuum is `φ² (g² W₁² + g² W₂² + (g W₃ − g' B)²)` and `ρ = 1` (`realified_rho_eq_one`).

`GaugeEmbedding A` (the symmetry-condition form of the premise, as in `RealifiedDoubletGauge`) holds
for `realifiedAction` and fails for `naturalAction` over `ℤ`: `gauge_embedding_independent`. So the
premise is independent of every axiom in the interface. `GaugeEmbedding.toRealifiedDoubletGauge`
and `GaugeEmbedding.toChiralProbeSplit` connect it to the earlier premises.

## Task 2: what the paper's named rows give, and the single named input

N12 places the Higgs in the weak doublet `V ⊂ 5` with hypercharge `y_H ≠ 0` and adopts a non-zero
doublet vacuum *vector* `v₀ ∈ V`. Those are statements about `H = A^{(H)}`; both models share `H`.
The question is whether they fix the action on `X_H`.

* They do not. With N12's charges on `A^{(H)}`, the dual `A^{(H)*}` carries the contragredient
  `su(2)` action and hypercharge `−y_H`; the tensor action on `A ⊗ A*` is then `naturalAction`
  (`natural_hypercharge_zero`, `naturalAction_TL_is_tensor`). So N12 plus the tensor structure
  *produces* the natural model; it does not exclude it.
* The realified model reads the right factor of the bidoublet `Φ = (H̃, H)` as a *label* carrying
  `±y_H`, i.e. after complexification `X_H ≅ H ⊕ H̃ = V ⊗ (𝟙_{+y} ⊕ 𝟙_{−y})`, not as `A*` with the opposite
  gauge action. That reading is the realification `X_H ≅ Res A^{(H)}` (restriction of scalars to the real form), a different
  identification of `X_H`.
* Schur obstruction (`natural_equivariant_zero`, ring form, no division): every additive map
  `ι : H → X_H` that intertwines the doublet action of `i, j, k` with the natural action is zero.
  So under the natural action N12's vacuum `v₀` maps to `0`, never to `η`
  (`natural_no_embedding`).

**Verdict.** The premise is not implied by N12, N37, the hypercharge Witt class, the matter
convention or `cartanHypercharge` (see the audit). It is exactly one extra input, recorded as the
Conditional class `HiggsRealifiedDoubletEmbedding A` (no instance): an additive, `R`-homogeneous,
norm-preserving map `ι` from N12's doublet `H` (with the doublet action) to `X_H` that intertwines
the gauge actions and sends N12's adopted vacuum `1 ∈ H` to `η = 1`. From it alone, for *any*
action `A` in the interface, the kinetic word on the vacuum is the electroweak mass form and
`ρ = 1` (`embedding_kinetic_word`, `embedding_rho_eq_one`). It is consistent
(`realifiedEmbeddingWitness`) and fails for the natural model.

All statements hold over an arbitrary `[CommRing R]` unless a concrete ring (`ℤ`) is named.
No placeholder proof, no axiom, no matrix type, no bundled linear map, no fraction, no measured value.
Vertex operators are not reordered: every quaternion product keeps its order.
-/

set_option autoImplicit false

namespace QOU.StandardModel.HiggsGaugeEmbeddingPremise

open Quaternion QOU.StandardModel.HiggsGaugeVertexWordsCustodialRho
open QOU.StandardModel.HiggsCovariantShadowObstruction
open QOU.StandardModel.ChiralProbeSplitReduction

section Interface

variable {R : Type*} [CommRing R]

/-! ### Shared objects: vacuum, copoint, closures -/

/-- The Higgs vacuum point `η = φ · 1 ∈ X_H` (coevaluation of `def:higgs-bidoublet-vacuum`). -/
def vacuum (φ : R) : ℍ[R] := (φ : ℍ[R])

/-- The copoint `ε : X_H → 𝟙`, the trace pairing `tr Φ = 2 re Φ`. -/
def copoint (Φ : ℍ[R]) : R := 2 * Φ.re

/-- The `ε_L ⊗ ε_R` closure of `Φ ⊗ Φ` on `X_H = V_L ⊗ V_R`: `2 det Φ = 2 normSq Φ`. -/
def epsLR (Φ : ℍ[R]) : R := 2 * normSq Φ

/-- Hypercharge letter `b k` on the right factor (`b = g' B`). -/
def yLetter (b : R) : ℍ[R] := ⟨0, 0, 0, b⟩

theorem yLetter_eq_rightLetter (g' B : R) : yLetter (g' * B) = rightLetter g' B := rfl

/-- **Closure `ε ∘ η = t`**, with `t = 2 = [2]_1` (pivotal dimension of `V` at the classical shadow). -/
theorem copoint_vacuum : copoint (vacuum (1 : R)) = 2 := by
  simp [copoint, vacuum]

/-- **`ε_L ⊗ ε_R` closure on the vacuum:** `2 φ²`. -/
theorem epsLR_vacuum (φ : R) : epsLR (vacuum φ) = 2 * φ ^ 2 := by
  simp [epsLR, vacuum, normSq_coe, sq]

/-- **The vacuum is `SU(2)_V`-invariant** (custodial diagonal). -/
theorem vacuum_custodial_invariant (u : ℍ[R]) (hu : normSq u = 1) (φ : R) :
    u * vacuum φ * star u = vacuum φ :=
  vacuum_custodial_fixed u hu φ

/-! ### The interface -/

/-- **An electroweak gauge action on the shared Higgs object `X_H = ℍ[R]`.** `TL ℓ` is the action
of the `su(2)_L` letter `ℓ` (an imaginary quaternion), `TY b` that of the hypercharge field `b`.
The fields are the axioms the core states for any gauge action. -/
structure HiggsGaugeAction (R : Type*) [CommRing R] where
  TL : ℍ[R] → ℍ[R] → ℍ[R]
  TY : R → ℍ[R] → ℍ[R]
  TL_add : ∀ ℓ a b, TL ℓ (a + b) = TL ℓ a + TL ℓ b
  TL_smul : ∀ ℓ (c : R) a, TL ℓ (c • a) = c • TL ℓ a
  TL_letter_add : ∀ ℓ m Φ, TL (ℓ + m) Φ = TL ℓ Φ + TL m Φ
  TY_add : ∀ b Φ Ψ, TY b (Φ + Ψ) = TY b Φ + TY b Ψ
  TY_smul : ∀ b (c : R) Φ, TY b (c • Φ) = c • TY b Φ
  TY_field_add : ∀ b b' Φ, TY (b + b') Φ = TY b Φ + TY b' Φ
  /-- `su(2)_L` bracket. -/
  TL_bracket : ∀ ℓ m Φ, TL ℓ (TL m Φ) - TL m (TL ℓ Φ) = TL (ℓ * m - m * ℓ) Φ
  /-- Hypercharge commutes with `su(2)_L`. -/
  TY_comm : ∀ ℓ b Φ, TL ℓ (TY b Φ) = TY b (TL ℓ Φ)
  /-- `ε_L ⊗ ε_R` (pivotal pairing) invariance: `su(2)_L` is skew. -/
  TL_skew : ∀ ℓ : ℍ[R], ℓ.re = 0 → ∀ Φ, (star Φ * TL ℓ Φ).re = 0
  /-- `ε_L ⊗ ε_R` (pivotal pairing) invariance: hypercharge is skew. -/
  TY_skew : ∀ b Φ, (star Φ * TY b Φ).re = 0
  /-- Custodial covariance of the `su(2)_L` letters. -/
  TL_custodial : ∀ u ℓ Φ : ℍ[R], normSq u = 1 →
    u * TL ℓ Φ * star u = TL (u * ℓ * star u) (u * Φ * star u)

/-- The covariant word of an action: `D Φ = TL ℓ Φ − TY b Φ`. -/
def word (A : HiggsGaugeAction R) (ℓ : ℍ[R]) (b : R) (Φ : ℍ[R]) : ℍ[R] := A.TL ℓ Φ - A.TY b Φ

/-! ### Model 1: the natural (tensor) action on `A ⊗ A*` -/

/-- **Natural action.** A letter acts on `A` by `ℓ` and on `A*` by the contragredient; a scalar
hypercharge `y` on `A` and `−y` on `A*` cancels. -/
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
  TL_custodial := fun u ℓ Φ hu => covWord_custodial_equivariant u ℓ ℓ Φ hu

/-- The natural `su(2)_L` action is the diagonal word `covWordGen ℓ ℓ`. -/
theorem naturalAction_TL_is_tensor (ℓ Φ : ℍ[R]) :
    (naturalAction : HiggsGaugeAction R).TL ℓ Φ = covWordGen ℓ ℓ Φ := rfl

/-- **The natural action is massless.** The vacuum is a gauge morphism: its word vanishes. -/
theorem naturalAction_vacuum_word (ℓ : ℍ[R]) (b φ : R) :
    word naturalAction ℓ b (vacuum φ) = 0 := by
  simp only [word, naturalAction, vacuum, coe_commutes, sub_self]

theorem naturalAction_massless (ℓ : ℍ[R]) (b φ : R) :
    normSq (word naturalAction ℓ b (vacuum φ)) = 0 := by
  rw [naturalAction_vacuum_word, map_zero]

/-- **The copoint is a gauge morphism for the natural action.** -/
theorem naturalAction_copoint_invariant (ℓ : ℍ[R]) (b : R) (Φ : ℍ[R]) :
    copoint (word naturalAction ℓ b Φ) = 0 := by
  have h := (eval_invariant_iff_diagonal ℓ ℓ).mpr rfl Φ
  simp only [copoint, word, naturalAction, sub_zero]
  simp only [covWordGen] at h
  rw [h, mul_zero]

/-! ### Model 2: the realified-doublet action -/

/-- **Realified-doublet action.** `su(2)_L` acts by left multiplication (weak index),
hypercharge by right multiplication by `b k` (the `(H̃, H)` label, complex structure `J = R_k`). -/
def realifiedAction : HiggsGaugeAction R where
  TL := fun ℓ Φ => ℓ * Φ
  TY := fun b Φ => Φ * yLetter b
  TL_add := fun ℓ a b => mul_add ℓ a b
  TL_smul := fun ℓ c a => mul_smul_comm c ℓ a
  TL_letter_add := fun ℓ m Φ => add_mul ℓ m Φ
  TY_add := fun b Φ Ψ => add_mul Φ Ψ _
  TY_smul := fun b c Φ => smul_mul_assoc c Φ _
  TY_field_add := fun b b' Φ => by
    rw [← mul_add]; congr 1; ext <;> simp [yLetter]
  TL_bracket := fun ℓ m Φ => by noncomm_ring
  TY_comm := fun ℓ b Φ => (mul_assoc ℓ Φ _).symm
  TL_skew := fun ℓ hℓ Φ => by
    obtain ⟨l0, l1, l2, l3⟩ := ℓ
    obtain ⟨a, b, c, d⟩ := Φ
    simp only at hℓ
    subst hℓ
    simp only [re_mul, imI_mul, imJ_mul, imK_mul, re_star, imI_star, imJ_star, imK_star]
    ring
  TY_skew := fun b Φ => by
    obtain ⟨a, b', c, d⟩ := Φ
    simp only [yLetter, re_mul, imI_mul, imJ_mul, imK_mul, re_star, imI_star, imJ_star,
      imK_star]
    ring
  TL_custodial := fun u ℓ Φ hu => by
    have h := covWord_custodial_equivariant u ℓ 0 Φ hu
    simpa [covWordGen] using h

/-- **The realified word is the electroweak word.** -/
theorem realified_word_eq_covWord (g g' W₁ W₂ W₃ B : R) (Φ : ℍ[R]) :
    word realifiedAction (leftLetter g W₁ W₂ W₃) (g' * B) Φ = covWord g g' W₁ W₂ W₃ B Φ := rfl

/-- **Realified masses.** The kinetic word on the vacuum is `φ² · gaugeMassForm`. -/
theorem realified_kinetic_word (g g' W₁ W₂ W₃ B φ : R) :
    normSq (word realifiedAction (leftLetter g W₁ W₂ W₃) (g' * B) (vacuum φ)) =
      φ ^ 2 * gaugeMassForm g g' W₁ W₂ W₃ B := by
  rw [realified_word_eq_covWord]; exact kinetic_word_on_vacuum g g' W₁ W₂ W₃ B φ

/-- **Realified `ρ = 1`.** With the neutral rotation the realified kinetic word on `(v + h) · 1` is
the six vertex words, and they satisfy `ρ = 1` in ring form. -/
theorem realified_rho_eq_one (g g' v h W₁ W₂ Z A : R) :
    normSq (word realifiedAction (leftLetter g W₁ W₂ (g * Z + g' * A)) (g' * (-g' * Z + g * A))
        (vacuum (v + h))) =
      mW2 g v * (W₁ ^ 2 + W₂ ^ 2) + mZ2 g g' v * Z ^ 2
      + h * (hWW g v * (W₁ ^ 2 + W₂ ^ 2) + hZZ g g' v * Z ^ 2)
      + h ^ 2 * (hhWW g * (W₁ ^ 2 + W₂ ^ 2) + hhZZ g g' * Z ^ 2) ∧
    mW2 g v * (g ^ 2 + g' ^ 2) * (g ^ 2 + g' ^ 2) = mZ2 g g' v * 1 * g ^ 2 := by
  refine ⟨?_, (rho_eq_one_ring_form g g' v).1⟩
  rw [realified_word_eq_covWord]
  exact vertex_words_expansion g g' v h W₁ W₂ Z A

/-! ### The premise in symmetry-condition form, and independence -/

/-- **Gauge embedding (symmetry-condition form).** Every `su(2)_L` letter is `J`-linear and commutes
with the `ε`-conjugation `H ↦ H̃ = (· * j)`; hypercharge commutes with every left multiplication
and is `J`-linear. Same conditions as `RealifiedDoubletGauge`, uniformly in the letter. -/
def GaugeEmbedding (A : HiggsGaugeAction R) : Prop :=
  (∀ ℓ Φ, A.TL ℓ (Φ * qK) = A.TL ℓ Φ * qK) ∧ (∀ ℓ Φ, A.TL ℓ (Φ * qJ) = A.TL ℓ Φ * qJ) ∧
  (∀ b x Φ, A.TY b (x * Φ) = x * A.TY b Φ) ∧ (∀ b Φ, A.TY b (Φ * qK) = A.TY b Φ * qK)

/-- `yLetter b` commutes with `k`. -/
theorem yLetter_comm_qK (b : R) : yLetter b * qK = qK * yLetter b := by
  ext <;> simp [yLetter, qK]

theorem realified_gaugeEmbedding : GaugeEmbedding (realifiedAction : HiggsGaugeAction R) := by
  refine ⟨fun ℓ Φ => ?_, fun ℓ Φ => ?_, fun b x Φ => ?_, fun b Φ => ?_⟩
  · exact (mul_assoc ℓ Φ qK).symm
  · exact (mul_assoc ℓ Φ qJ).symm
  · exact mul_assoc x Φ _
  · change Φ * qK * yLetter b = Φ * yLetter b * qK
    rw [mul_assoc, ← yLetter_comm_qK, mul_assoc]

/-- The natural action is not a gauge embedding (over `ℤ`): `[i, k] = −2 j ≠ 0 = [i, 1] k`. -/
theorem natural_not_gaugeEmbedding : ¬ GaugeEmbedding (naturalAction : HiggsGaugeAction ℤ) := by
  rintro ⟨hK, -, -, -⟩
  have h := congrArg QuaternionAlgebra.imJ (hK qI 1)
  simp [naturalAction, qI, qK] at h

/-- The skewness field gives `(TL ℓ 1).re = 0`. -/
theorem TL_one_re (A : HiggsGaugeAction R) (ℓ : ℍ[R]) (hℓ : ℓ.re = 0) : (A.TL ℓ 1).re = 0 := by
  simpa using A.TL_skew ℓ hℓ 1

theorem TY_one_re (A : HiggsGaugeAction R) (b : R) : (A.TY b 1).re = 0 := by
  simpa using A.TY_skew b 1

/-- **Bridge to the earlier premise.** A gauge embedding gives, for each letter, a
`RealifiedDoubletGauge`. -/
def GaugeEmbedding.toRealifiedDoubletGauge (A : HiggsGaugeAction R) (h : GaugeEmbedding A)
    (ℓ : ℍ[R]) (hℓ : ℓ.re = 0) (b : R) : RealifiedDoubletGauge R where
  TL := A.TL ℓ
  TY := A.TY b
  TL_add := A.TL_add ℓ
  TL_smul := A.TL_smul ℓ
  TL_J := h.1 ℓ
  TL_C := h.2.1 ℓ
  TL_skew := TL_one_re A ℓ hℓ
  TY_left := h.2.2.1 b
  TY_J := h.2.2.2 b
  TY_skew := TY_one_re A b

/-- … and hence a `ChiralProbeSplit` (`2` cancellable). -/
def GaugeEmbedding.toChiralProbeSplit (A : HiggsGaugeAction R) (h : GaugeEmbedding A)
    (ℓ : ℍ[R]) (hℓ : ℓ.re = 0) (b : R) (h2 : ∀ x : R, 2 * x = 0 → x = 0) : ChiralProbeSplit R :=
  (GaugeEmbedding.toRealifiedDoubletGauge A h ℓ hℓ b).toChiralProbeSplit h2

/-- **Independence (Task 1).** Over `ℤ` both actions satisfy every axiom of the interface (they are
terms of `HiggsGaugeAction ℤ`, sharing `η`, `ε`, the closures and the custodial invariance of `η`);
the gauge embedding holds for one and fails for the other; the natural action is massless and the
realified one has a non-zero mass form. -/
theorem gauge_embedding_independent :
    GaugeEmbedding (realifiedAction : HiggsGaugeAction ℤ) ∧
    ¬ GaugeEmbedding (naturalAction : HiggsGaugeAction ℤ) ∧
    (∀ (ℓ : ℍ[ℤ]) (b φ : ℤ), normSq (word naturalAction ℓ b (vacuum φ)) = 0) ∧
    normSq (word realifiedAction (leftLetter (1 : ℤ) 1 0 0) (1 * 1) (vacuum 1)) = 2 := by
  refine ⟨realified_gaugeEmbedding, natural_not_gaugeEmbedding, naturalAction_massless, ?_⟩
  rw [realified_kinetic_word]
  simp [gaugeMassForm]

end Interface

/-! ## Task 2: N12's doublet, the Schur obstruction, and the single named input -/

section Embedding

variable {R : Type*} [CommRing R]

/-- **N12's doublet `H ∈ V ⊗ 𝟙_{y_H}`, realified.** The doublet action on `H` itself; the vacuum
vector `v₀ = 1`. As an action it is `realifiedAction` (on `H`, not on `X_H`). -/
def n12Doublet : HiggsGaugeAction R := realifiedAction

/-- N12 on `H`: an `su(2)_L` letter acts as a doublet (Clifford relation `ℓ² = −|ℓ|²`). -/
theorem n12_doublet_clifford (ℓ Φ : ℍ[R]) (hℓ : ℓ.re = 0) :
    (n12Doublet : HiggsGaugeAction R).TL ℓ ((n12Doublet : HiggsGaugeAction R).TL ℓ Φ) =
      -(normSq ℓ • Φ) := by
  obtain ⟨l0, l1, l2, l3⟩ := ℓ
  simp only at hℓ
  subst hℓ
  change _ * (_ * Φ) = _
  rw [← mul_assoc]
  ext <;> simp [normSq_def'] <;> ring

/-- N12 on `H`: the unbroken photon `T₃ + Y/2` (letter `c k`, field `c`) fixes the vacuum `v₀`. -/
theorem n12_photon_stabilizer (c : R) :
    word (n12Doublet : HiggsGaugeAction R) ⟨0, 0, 0, c⟩ c 1 = 0 := by
  ext <;> simp [word, n12Doublet, realifiedAction, yLetter]

/-- On `X_H` with the natural action the Clifford relation fails: `[i, [i, 1]] = 0 ≠ −1`. So the
natural `X_H` is not a doublet (it is `1 ⊕ 3`). -/
theorem natural_not_doublet :
    (naturalAction : HiggsGaugeAction ℤ).TL qI ((naturalAction : HiggsGaugeAction ℤ).TL qI 1) ≠
      -(normSq (qI : ℍ[ℤ]) • (1 : ℍ[ℤ])) := by
  intro h
  have := congrArg QuaternionAlgebra.re h
  simp [naturalAction, qI, normSq_def'] at this

/-- **Schur obstruction (ring form).** An additive map `ι : H → X_H` intertwining the doublet
action of the letters `i, j, k` with the natural action is zero. No division: each letter kills
two components (`i`: `re, imI`; `j`: `imJ`; `k`: `imK`). -/
theorem natural_equivariant_zero (ι : ℍ[R] → ℍ[R]) (hadd : ∀ a b, ι (a + b) = ι a + ι b)
    (heq : ∀ ℓ Φ, ι (ℓ * Φ) = ℓ * ι Φ - ι Φ * ℓ) (Φ : ℍ[R]) : ι Φ = 0 := by
  have h0 : ι 0 = 0 := by
    have := hadd 0 0
    rw [add_zero] at this
    exact left_eq_add.mp this
  have hneg : ∀ a, ι (-a) = -ι a := fun a => by
    have := hadd (-a) a
    rw [neg_add_cancel, h0] at this
    exact eq_neg_of_add_eq_zero_left this.symm
  have sq : ∀ ℓ : ℍ[R], ℓ * ℓ = -1 → ι Φ = -(ℓ * (ℓ * ι Φ - ι Φ * ℓ) - (ℓ * ι Φ - ι Φ * ℓ) * ℓ) :=
    fun ℓ hℓ => by
      have e : ι (ℓ * (ℓ * Φ)) = -ι Φ := by rw [← mul_assoc, hℓ, neg_one_mul, hneg]
      rw [heq, heq] at e
      rw [e, neg_neg]
  have hI := sq qI (by ext <;> simp [qI])
  have hJ := sq qJ (by ext <;> simp [qJ])
  have hK := sq qK (by ext <;> simp [qK])
  set x := ι Φ
  have i0 := congrArg QuaternionAlgebra.re hI
  have i1 := congrArg QuaternionAlgebra.imI hI
  have j2 := congrArg QuaternionAlgebra.imJ hJ
  have k3 := congrArg QuaternionAlgebra.imK hK
  simp [qI, qJ, qK] at i0 i1 j2 k3
  ext
  · simp only [Quaternion.re_zero]; linear_combination i0
  · simp only [Quaternion.imI_zero]; linear_combination i1
  · simp only [Quaternion.imJ_zero]; linear_combination j2
  · simp only [Quaternion.imK_zero]; linear_combination k3

/-- **The single named input (Conditional class, no instance).** The Higgs object `X_H`, with the
gauge action `A`, is the realification of N12's doublet `H`: there is an additive, `R`-homogeneous,
pairing-preserving map `ι : H → X_H` intertwining the doublet action with `A` and sending N12's
adopted vacuum vector `v₀ = 1` to the bidoublet vacuum `η = 1`. -/
class HiggsRealifiedDoubletEmbedding (A : HiggsGaugeAction R) where
  ι : ℍ[R] → ℍ[R]
  ι_add : ∀ a b, ι (a + b) = ι a + ι b
  ι_smul : ∀ (c : R) a, ι (c • a) = c • ι a
  ι_TL : ∀ ℓ Φ, ι ((n12Doublet : HiggsGaugeAction R).TL ℓ Φ) = A.TL ℓ (ι Φ)
  ι_TY : ∀ b Φ, ι ((n12Doublet : HiggsGaugeAction R).TY b Φ) = A.TY b (ι Φ)
  ι_vacuum : ι 1 = 1
  ι_normSq : ∀ Φ, normSq (ι Φ) = normSq Φ

/-- **Masses from the named input, for any action.** -/
theorem embedding_kinetic_word (A : HiggsGaugeAction R) [E : HiggsRealifiedDoubletEmbedding A]
    (g g' W₁ W₂ W₃ B φ : R) :
    normSq (word A (leftLetter g W₁ W₂ W₃) (g' * B) (vacuum φ)) =
      φ ^ 2 * gaugeMassForm g g' W₁ W₂ W₃ B := by
  have hv : E.ι (vacuum φ) = vacuum φ := by
    have e : vacuum φ = φ • (1 : ℍ[R]) := by ext <;> simp [vacuum]
    rw [e, E.ι_smul, E.ι_vacuum]
  have hsub : ∀ a b, E.ι (a - b) = E.ι a - E.ι b := fun a b => by
    have := E.ι_add (a - b) b
    rw [sub_add_cancel] at this
    rw [this, add_sub_cancel_right]
  have hw : word A (leftLetter g W₁ W₂ W₃) (g' * B) (vacuum φ) =
      E.ι (word realifiedAction (leftLetter g W₁ W₂ W₃) (g' * B) (vacuum φ)) := by
    simp only [word]
    rw [hsub]
    have h1 := E.ι_TL (leftLetter g W₁ W₂ W₃) (vacuum φ)
    have h2 := E.ι_TY (g' * B) (vacuum φ)
    rw [hv] at h1 h2
    exact (congrArg₂ _ h1 h2).symm
  rw [hw, E.ι_normSq, realified_kinetic_word]

/-- **`ρ = 1` from the named input, for any action.** -/
theorem embedding_rho_eq_one (A : HiggsGaugeAction R) [HiggsRealifiedDoubletEmbedding A]
    (g g' v h W₁ W₂ Z A' : R) :
    normSq (word A (leftLetter g W₁ W₂ (g * Z + g' * A')) (g' * (-g' * Z + g * A'))
        (vacuum (v + h))) =
      mW2 g v * (W₁ ^ 2 + W₂ ^ 2) + mZ2 g g' v * Z ^ 2
      + h * (hWW g v * (W₁ ^ 2 + W₂ ^ 2) + hZZ g g' v * Z ^ 2)
      + h ^ 2 * (hhWW g * (W₁ ^ 2 + W₂ ^ 2) + hhZZ g g' * Z ^ 2) ∧
    mW2 g v * (g ^ 2 + g' ^ 2) * (g ^ 2 + g' ^ 2) = mZ2 g g' v * 1 * g ^ 2 := by
  refine ⟨?_, (rho_eq_one_ring_form g g' v).1⟩
  rw [embedding_kinetic_word, ← realified_kinetic_word]
  exact (realified_rho_eq_one g g' v h W₁ W₂ Z A').1

/-- **The named input fails for the natural action** (any nontrivial ring): by the Schur
obstruction `ι = 0`, so `ι 1 = 0 ≠ 1 = η`. -/
theorem natural_no_embedding [Nontrivial R] :
    IsEmpty (HiggsRealifiedDoubletEmbedding (naturalAction : HiggsGaugeAction R)) := by
  refine ⟨fun E => ?_⟩
  have h := natural_equivariant_zero E.ι E.ι_add (fun ℓ Φ => E.ι_TL ℓ Φ) 1
  rw [E.ι_vacuum] at h
  exact one_ne_zero h

/-- **Consistency (not an instance).** The realified action carries the named input, with `ι = id`. -/
def realifiedEmbeddingWitness :
    HiggsRealifiedDoubletEmbedding (realifiedAction : HiggsGaugeAction R) where
  ι := id
  ι_add := fun _ _ => rfl
  ι_smul := fun _ _ => rfl
  ι_TL := fun _ _ => rfl
  ι_TY := fun _ _ => rfl
  ι_vacuum := rfl
  ι_normSq := fun _ => rfl

/-- **Non-vacuity over `ℤ`.** The named input is satisfiable (realified model) and refutable
(natural model) on the same `X_H`, `η`, `ε`; under it the mass form at `W₁ = B = 1` is `2`. -/
theorem embedding_nonvacuous :
    Nonempty (HiggsRealifiedDoubletEmbedding (realifiedAction : HiggsGaugeAction ℤ)) ∧
    IsEmpty (HiggsRealifiedDoubletEmbedding (naturalAction : HiggsGaugeAction ℤ)) ∧
    normSq (word (realifiedAction : HiggsGaugeAction ℤ) (leftLetter 1 1 0 0) (1 * 1)
      (vacuum 1)) = 2 := by
  refine ⟨⟨realifiedEmbeddingWitness⟩, natural_no_embedding, ?_⟩
  rw [realified_kinetic_word]; simp [gaugeMassForm]

end Embedding

end QOU.StandardModel.HiggsGaugeEmbeddingPremise
