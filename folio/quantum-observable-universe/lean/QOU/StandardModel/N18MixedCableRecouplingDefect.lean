/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.QuantumSixJ.SpinHalfHook
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.StdBasis

/-!
# Root `N18`: the `(2,1)` mixed-cable cut, its forced recoupling weights, and the exact defect

Three spin-½ strands carry the hook `(2,1)` with a rank-two multiplicity space. A piece glued on
strands `(12)` is diagonal in the `((12)3)` basis, a piece glued on `(23)` in the `(1(23))` basis,
and the cleared change of basis is `F = [[-1, u₃], [1, 1]]` with `u₃ = δ² - 1` (`δ = [2]_q`,
`u₃ = [3]_q`), the spin-½ quantum `6j` matrix with denominators cleared.

1. **The weights are forced by the Temperley–Lieb relations** (`tl_recoupling_weights`): in any
   ring with `e₁² = δ e₁`, `e₁ e₂ e₁ = e₁`, the cleared complement `f₂ = δ - e₂` satisfies
   `e₁ f₂ e₁ = (δ² - 1) e₁`. Normalised, the transition weights are `1/[2]²` and `[3]/[2]²`.
   No channel is imposed to obtain them.
2. **`F` is a cleared involution** (`recoupling_sq`): `F² = δ² · 1`.
3. **The glued trace** (`glued_trace_eq`): for `A = diag(a₀, a₁)` and `B = diag(b₀, b₁)`,
   `Tr(A · F B F) = a₀ (b₀ + u₃ b₁) + a₁ (u₃ b₀ + b₁)`.
4. **Exact defect of the scalar cut** (`mixed_cable_defect`):
   `2 Tr(A F B F) - δ² Tr A · Tr B = -(δ² - 2) (a₀ - a₁) (b₀ - b₁)`.
5. **Characterisation** (`mixed_cable_multiplicative_iff`): without zero divisors and with
   `δ² ≠ 2`, the trace factorises across the `(2,1)` cable exactly when one of the two pieces is
   scalar on the multiplicity space.

6. **Central pieces pass** (`central_piece_balanced`): a piece that commutes with the block's
   matrix units has equal diagonal weights, so extensivity through the cable is derived for it.
7. **Generators fail** (`generator_site_defect`): two crossings glued through the cable have
   defect `-(δ² - 2) δ²`.

8. **Bridges to `SpinHalfHook`** (section `Bridge`): the weights are `IsTLPair.mul_compl_mul`
   (`isTLPair_recoupling_weights`); `F` is `hookF` up to a sign gauge (`recoupling_eq_hookF_gauge`);
   the glued trace and the defect are traces of endomorphisms of the hook module
   (`trace_piece_mul_eq_gluedTrace`, `mixed_cable_defect_trace`); the cleared coefficient is
   `δ (δ² - 2) = [4]` (`defect_coefficient_qInt_four`).
9. **Commuting pieces** (`hook_commutant_scalar`, `commuting_piece_no_defect`): a piece commuting
   with both generators is scalar on the hook and has no defect against any piece.

So recoupling forces the transition weights but not extensivity: through a mixed cable the
normalised trace is multiplicative only on a piece that is scalar on the hook. `0 sorry`, no
custom axioms, no measured values.
-/

set_option autoImplicit false

namespace QOU.StandardModel.N18Recoupling

/-- **Recoupling weights from the Temperley–Lieb relations.** With `e₁² = δ e₁` and
`e₁ e₂ e₁ = e₁`, the complement `δ - e₂` is cut by `e₁` to `(δ² - 1) e₁`. -/
theorem tl_recoupling_weights {H : Type*} [Ring H] (δ e₁ e₂ : H)
    (hδ : ∀ x : H, δ * x = x * δ) (h1 : e₁ * e₁ = δ * e₁) (h121 : e₁ * e₂ * e₁ = e₁) :
    e₁ * (δ - e₂) * e₁ = (δ * δ - 1) * e₁ := by
  have h : e₁ * δ * e₁ = δ * δ * e₁ := by
    rw [← hδ e₁, mul_assoc, h1, ← mul_assoc]
  rw [mul_sub, sub_mul, h, h121, sub_mul, one_mul]

/-- **Central pieces are scalar on the hook.** Let `τ` be a trace and `E₀₁, E₁₀` quasi matrix units
of the block, `τ(z E₀₁E₁₀) = c τ(z E₀₀)` and `τ(z E₁₀E₀₁) = c τ(z E₁₁)`. If `z` commutes with `E₀₁`
(in particular if `z` is central in the cable window: a full twist, a symmetric function of the
Jucys–Murphy elements) its two diagonal weights agree, `c τ(z E₀₀) = c τ(z E₁₁)`. -/
theorem central_piece_balanced {H R : Type*} [Ring H] [CommRing R] (τ : H → R)
    (hτ : ∀ x y : H, τ (x * y) = τ (y * x)) (c : R) (z E00 E01 E10 E11 : H)
    (h0 : τ (z * (E01 * E10)) = c * τ (z * E00)) (h1 : τ (z * (E10 * E01)) = c * τ (z * E11))
    (hz : z * E01 = E01 * z) :
    c * τ (z * E00) = c * τ (z * E11) := by
  rw [← h0, ← h1, ← mul_assoc, hz, mul_assoc, hτ, mul_assoc]

section Cleared

variable {R : Type*} [CommRing R]

/-- Cleared spin-½ recoupling matrix `F = [[-1, u₃], [1, 1]]` applied to `(x₀, x₁)`. -/
def recoupling (u₃ : R) (x : R × R) : R × R :=
  (-x.1 + u₃ * x.2, x.1 + x.2)

/-- `F² = δ² · 1` when `u₃ = δ² - 1`. -/
theorem recoupling_sq (δ : R) (x : R × R) :
    recoupling (δ ^ 2 - 1) (recoupling (δ ^ 2 - 1) x) = (δ ^ 2 * x.1, δ ^ 2 * x.2) := by
  simp only [recoupling]
  ext <;> ring

/-- Diagonal entries of `F · diag(b₀, b₁) · F`, read off the two basis vectors. -/
def conjDiag (u₃ b₀ b₁ : R) : R × R :=
  let c₀ := recoupling u₃ (b₀ * (recoupling u₃ (1, 0)).1, b₁ * (recoupling u₃ (1, 0)).2)
  let c₁ := recoupling u₃ (b₀ * (recoupling u₃ (0, 1)).1, b₁ * (recoupling u₃ (0, 1)).2)
  (c₀.1, c₁.2)

/-- The glued trace `Tr(A · F B F)` for diagonal `A`, `B`. -/
def gluedTrace (u₃ a₀ a₁ b₀ b₁ : R) : R :=
  a₀ * (conjDiag u₃ b₀ b₁).1 + a₁ * (conjDiag u₃ b₀ b₁).2

theorem glued_trace_eq (u₃ a₀ a₁ b₀ b₁ : R) :
    gluedTrace u₃ a₀ a₁ b₀ b₁ = a₀ * (b₀ + u₃ * b₁) + a₁ * (u₃ * b₀ + b₁) := by
  simp only [gluedTrace, conjDiag, recoupling]
  ring

/-- **Exact defect of the scalar cut through the `(2,1)` cable.** -/
theorem mixed_cable_defect (δ a₀ a₁ b₀ b₁ : R) :
    2 * gluedTrace (δ ^ 2 - 1) a₀ a₁ b₀ b₁ - δ ^ 2 * ((a₀ + a₁) * (b₀ + b₁)) =
      -((δ ^ 2 - 2) * ((a₀ - a₁) * (b₀ - b₁))) := by
  rw [glued_trace_eq]
  ring

/-- **Characterisation.** Without zero divisors and with `δ² ≠ 2`, the trace factorises across the
mixed cable exactly when one piece is scalar on the multiplicity space. -/
theorem mixed_cable_multiplicative_iff [NoZeroDivisors R] (δ a₀ a₁ b₀ b₁ : R)
    (hδ : δ ^ 2 - 2 ≠ 0) :
    2 * gluedTrace (δ ^ 2 - 1) a₀ a₁ b₀ b₁ = δ ^ 2 * ((a₀ + a₁) * (b₀ + b₁)) ↔
      a₀ = a₁ ∨ b₀ = b₁ := by
  rw [← sub_eq_zero, mixed_cable_defect, neg_eq_zero]
  constructor
  · intro h
    rcases mul_eq_zero.mp h with h | h
    · exact absurd h hδ
    · rcases mul_eq_zero.mp h with h | h
      · exact Or.inl (sub_eq_zero.mp h)
      · exact Or.inr (sub_eq_zero.mp h)
  · rintro (h | h)
    · rw [h, sub_self, zero_mul, mul_zero]
    · rw [h, sub_self, mul_zero, mul_zero]

/-- **The generator site.** A crossing on strands `(12)` acts on the hook by `diag(-q⁻¹, q)` in its
own path basis, and a crossing on `(23)` likewise in the other. Their glued trace is the Coxeter
character `Tr(σ₁σ₂) = -1`, cleared: `-δ²`. -/
theorem generator_site_trace (q qi : R) (hq : q * qi = 1) :
    gluedTrace ((q + qi) ^ 2 - 1) (-qi) q (-qi) q = -(q + qi) ^ 2 := by
  rw [glued_trace_eq]
  linear_combination (-2 * (q + qi) ^ 2) * hq

/-- **The defect at the generator site is not zero**: it is `-(δ² - 2) δ²`, so two crossings glued
through the `(2,1)` cable are not extensive unless `δ² = 2` or `δ = 0`. -/
theorem generator_site_defect (q qi : R) :
    2 * gluedTrace ((q + qi) ^ 2 - 1) (-qi) q (-qi) q -
        (q + qi) ^ 2 * ((-qi + q) * (-qi + q)) =
      -(((q + qi) ^ 2 - 2) * (q + qi) ^ 2) := by
  rw [mixed_cable_defect]
  ring

/-- **Defect through the reaction coefficients.** A two-strand piece `α + β σ` has hook weights
`α - β q⁻¹` and `α + β q`; its splitting is `β δ`. For `A = α + β σ₁` and `B = α' + β' σ₂` the
defect is `-(δ² - 2) δ² β β'`: it sees only the `σ`-coefficients, never the scalar parts. The
backscatter `σ - σ⁻¹ = (q - q⁻¹) · 1` has `β = 0`. -/
theorem reaction_defect (q qi α β α' β' : R) :
    2 * gluedTrace ((q + qi) ^ 2 - 1) (α - β * qi) (α + β * q) (α' - β' * qi) (α' + β' * q) -
        (q + qi) ^ 2 * ((α - β * qi + (α + β * q)) * (α' - β' * qi + (α' + β' * q))) =
      -(((q + qi) ^ 2 - 2) * (q + qi) ^ 2 * (β * β')) := by
  rw [mixed_cable_defect]
  ring

/-- **The coefficient in pressure and backscatter form.** With `q q⁻¹ = 1`, `Q = δ - 2` the bulk
quantum pressure and `h = q - q⁻¹` the backscatter scalar: `δ² - 2 = Q (Q + 4) + 2 = h² + 2`.
At `q = 1` it is `2`: the defect is already classical. -/
theorem defect_coefficient_forms (q qi : R) (hq : q * qi = 1) :
    (q + qi) ^ 2 - 2 = (q + qi - 2) * (q + qi - 2 + 4) + 2 ∧
      (q + qi) ^ 2 - 2 = (q - qi) ^ 2 + 2 := by
  refine ⟨by ring, ?_⟩
  linear_combination 4 * hq

/-- The one-row comparison: on a rank-one cut the trace factorises identically. -/
theorem scalar_cable_multiplicative (a b : R) : (a * b) * 1 = a * b := mul_one _

/-- **Bridge to `MathlibExt.QuantumSixJ`.** The glued trace is the sum of the two diagonal weights
against the transition weights `hookF i j * hookF j i` of the cleared spin-½ associator. -/
theorem glued_trace_eq_hookF (δ a₀ a₁ b₀ b₁ : R) :
    gluedTrace (MathlibExt.QuantumSixJ.qInt δ 3) a₀ a₁ b₀ b₁ =
      ∑ i : Fin 2, ∑ j : Fin 2, ![a₀, a₁] i * ![b₀, b₁] j *
        (MathlibExt.QuantumSixJ.hookF δ i j * MathlibExt.QuantumSixJ.hookF δ j i) := by
  rw [glued_trace_eq]
  simp [Fin.sum_univ_two, MathlibExt.QuantumSixJ.hookF]
  ring

end Cleared

/-! ## Bridges to `MathlibExt.QuantumSixJ.SpinHalfHook`

The cleared statements above are stated on bare coefficient pairs. The lemmas below tie them to the
hook module `R × R` of `SpinHalfHook` (generators `hookE₁ δ`, `hookE₂ δ`, associator `hookF δ`), so
the weights, the glued trace and the defect are read off genuine endomorphisms and their trace. -/

section Bridge

open MathlibExt.QuantumSixJ

variable {R : Type*} [CommRing R]

/-- **The forced weights, from `IsTLPair`.** The recoupling weight `tl_recoupling_weights` is
`IsTLPair.mul_compl_mul` with `[3] = δ² - 1` written out. -/
theorem isTLPair_recoupling_weights {A : Type*} [Ring A] [Algebra R A] {δ : R} {e₁ e₂ : A}
    (h : IsTLPair δ e₁ e₂) :
    e₁ * (δ • (1 : A) - e₂) * e₁ = (δ ^ 2 - 1) • e₁ := by
  rw [h.mul_compl_mul, qInt_three]

/-- **`F` is `hookF` up to gauge.** The cleared matrix `F = [[-1, u₃], [1, 1]]` of this file is
`diag(-1, 1) · hookF · diag(1, -1)`: the two differ only by the sign of one basis vector on each
side, which leaves every squared weight `F i j * F j i` unchanged. -/
theorem recoupling_eq_hookF_gauge (δ : R) (x : R × R) :
    recoupling (qInt δ 3) x =
      (-(∑ j, hookF δ 0 j * ![x.1, -x.2] j), ∑ j, hookF δ 1 j * ![x.1, -x.2] j) := by
  simp only [recoupling, hookF, Fin.sum_univ_two]
  ext <;> simp
  ring

/-- A piece glued on strands `(12)`, cleared: `a₀ e₁ + a₁ (δ - e₁)`, which is `δ` times
`a₀ p + a₁ (1 - p)` with `p` the colour-`0` projector of strands `1, 2`. -/
def piece₁ (δ a₀ a₁ : R) : Module.End R (R × R) :=
  a₀ • hookE₁ δ + a₁ • (δ • (1 : Module.End R (R × R)) - hookE₁ δ)

/-- A piece glued on strands `(23)`, cleared: `b₀ e₂ + b₁ (δ - e₂)`. -/
def piece₂ (δ b₀ b₁ : R) : Module.End R (R × R) :=
  b₀ • hookE₂ δ + b₁ • (δ • (1 : Module.End R (R × R)) - hookE₂ δ)

/-- Trace of an endomorphism of `R × R`, read off the two coordinate summands without matrices. -/
theorem trace_prod_eq (f : Module.End R (R × R)) :
    LinearMap.trace R (R × R) f = (f (1, 0)).1 + (f (0, 1)).2 := by
  have hdt :
      dualTensorHom R (R × R) (R × R)
          (TensorProduct.tmul R (LinearMap.fst R R R) (f (1, 0)) +
           TensorProduct.tmul R (LinearMap.snd R R R) (f (0, 1))) = f := by
    apply LinearMap.ext; rintro ⟨a, b⟩
    simp only [map_add, LinearMap.add_apply, dualTensorHom_apply, LinearMap.fst_apply,
      LinearMap.snd_apply]
    rw [← map_smul, ← map_smul, ← map_add]
    congr 1; ext <;> simp
  have h := LinearMap.congr_fun (LinearMap.trace_eq_contract R (R × R))
    (TensorProduct.tmul R (LinearMap.fst R R R) (f (1, 0)) +
      TensorProduct.tmul R (LinearMap.snd R R R) (f (0, 1)))
  rw [LinearMap.comp_apply, hdt] at h
  simpa only [map_add, contractLeft_apply, LinearMap.fst_apply, LinearMap.snd_apply] using h

/-- Each cleared piece has trace `δ` times the sum of its two weights. -/
theorem trace_piece₁ (δ a₀ a₁ : R) :
    LinearMap.trace R (R × R) (piece₁ δ a₀ a₁) = δ * (a₀ + a₁) := by
  rw [trace_prod_eq]; simp [piece₁]; ring

theorem trace_piece₂ (δ b₀ b₁ : R) :
    LinearMap.trace R (R × R) (piece₂ δ b₀ b₁) = δ * (b₀ + b₁) := by
  rw [trace_prod_eq]; simp [piece₂]; ring

/-- **The glued trace is the trace on the hook module.** The trace of the product of the two cleared
pieces, as endomorphisms of the hook module, is `gluedTrace (δ² - 1)`. -/
theorem trace_piece_mul_eq_gluedTrace (δ a₀ a₁ b₀ b₁ : R) :
    LinearMap.trace R (R × R) (piece₁ δ a₀ a₁ * piece₂ δ b₀ b₁) =
      gluedTrace (δ ^ 2 - 1) a₀ a₁ b₀ b₁ := by
  rw [trace_prod_eq, glued_trace_eq]
  simp [piece₁, piece₂, Module.End.mul_apply]
  ring

/-- **The defect, as traces of endomorphisms.** On the hook module,
`2 Tr(A B) - Tr A · Tr B = -(δ² - 2)(a₀ - a₁)(b₀ - b₁)`, where `2 = Tr 1` is the dimension of the
multiplicity space. -/
theorem mixed_cable_defect_trace (δ a₀ a₁ b₀ b₁ : R) :
    LinearMap.trace R (R × R) 1 * LinearMap.trace R (R × R) (piece₁ δ a₀ a₁ * piece₂ δ b₀ b₁) -
        LinearMap.trace R (R × R) (piece₁ δ a₀ a₁) *
          LinearMap.trace R (R × R) (piece₂ δ b₀ b₁) =
      -((δ ^ 2 - 2) * ((a₀ - a₁) * (b₀ - b₁))) := by
  have h1 : LinearMap.trace R (R × R) 1 = 2 := by
    rw [trace_prod_eq]; simp; norm_num
  rw [h1, trace_piece_mul_eq_gluedTrace, trace_piece₁, trace_piece₂, ← mixed_cable_defect]
  ring

/-- **The defect coefficient is `[4] / [2]`.** Cleared: `δ (δ² - 2) = [4]`. The defect vanishes
identically exactly where `[4] = [2](δ² - 2)` loses its second factor. -/
theorem defect_coefficient_qInt_four (δ : R) : δ * (δ ^ 2 - 2) = qInt δ 4 :=
  (qInt_four δ).symm

/-- **Commutant of the hook module.** An endomorphism of the hook module that commutes with both
generators is a scalar. No hypothesis on `δ`. -/
theorem hook_commutant_scalar (δ : R) (z : Module.End R (R × R))
    (h₁ : z * hookE₁ δ = hookE₁ δ * z) (h₂ : z * hookE₂ δ = hookE₂ δ * z) :
    z = (z (1, 0)).1 • (1 : Module.End R (R × R)) := by
  have e1 := congrArg (fun f => f (0, 1)) h₁
  have e2 := congrArg (fun f => f (1, 0)) h₂
  simp only [Module.End.mul_apply, hookE₁_apply, hookE₂_apply, Prod.ext_iff] at e1 e2
  simp at e1 e2
  have hz : ∀ v : R × R, z v = v.1 • z (1, 0) + v.2 • z (0, 1) := by
    intro v
    rw [← map_smul, ← map_smul, ← map_add]
    congr 1
    ext <;> simp
  refine LinearMap.ext fun v => ?_
  rw [hz v]
  simp only [LinearMap.smul_apply, Module.End.one_apply, Prod.ext_iff, Prod.smul_fst,
    Prod.smul_snd, Prod.fst_add, Prod.snd_add, smul_eq_mul]
  constructor
  · linear_combination v.2 * e2.1
  · linear_combination v.1 * e1.2 + v.2 * e2.2 + v.2 * δ * e1.2

/-- **A piece commuting with both generators passes through the cable.** For such `z` and every
endomorphism `Y` of the hook module, `2 Tr(z Y) = Tr z · Tr Y`: no defect. This is the case of any
natural endomorphism, in particular of the convolution action `act_X` of the frame coaction (see the
module note below). -/
theorem commuting_piece_no_defect (δ : R) (z Y : Module.End R (R × R))
    (h₁ : z * hookE₁ δ = hookE₁ δ * z) (h₂ : z * hookE₂ δ = hookE₂ δ * z) :
    LinearMap.trace R (R × R) 1 * LinearMap.trace R (R × R) (z * Y) =
      LinearMap.trace R (R × R) z * LinearMap.trace R (R × R) Y := by
  rw [hook_commutant_scalar δ z h₁ h₂]
  simp only [smul_mul_assoc, one_mul, map_smul, smul_eq_mul]
  ring

end Bridge

/-!
## Note: the reaction coefficient is not the frame coaction

The convolution action `act_X : A ⊗ X → X` of the frame coaction is natural in `X`
(`prop:transcription-naturality-tannakian-comparison`, statement 2), so for each `a` its transcription
commutes with the image of every morphism of `C`, in particular with the crossings and the
Temperley–Lieb generators on three strands. On the hook module it is therefore a scalar
(`hook_commutant_scalar`), and it passes through the `(2,1)` cable with zero defect
(`commuting_piece_no_defect`). The reaction coefficient `β` of `reaction_defect` is the coefficient
of one crossing `σ` in a two-strand piece `α + β σ`: it commutes with one generator, not with both.
So `β` is not the frame coaction, and a piece with nonzero defect is never a frame-coaction piece.
The step from naturality of `act_X` to commuting with `hookE₁`, `hookE₂` is stated here in prose; it
is not formalised in Lean.

## Note: one-row colours and the hook block

`HeckeTemperleyLieb.KaroubiTLDecomp` shows that every simple object of the Karoubi envelope of
Temperley–Lieb is a Jones–Wenzl projector, a one-row colour, with `End = R`. A cable carrying a
projector is therefore scalar. An uncoloured three-strand cable is not simple: it is
`S 3 ⊕ S 1 ⊕ S 1`, and the hook `(2,1)` block is the `2 × 2` matrix algebra of the repeated summand
`S 1`. The two statements concern different cables and do not conflict.
-/

end QOU.StandardModel.N18Recoupling
