/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.QuantumSixJ.SpinHalfHook
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.StdBasis

/-!
# Traces on the spin-½ hook module

The hook module `R × R` of `MathlibExt.QuantumSixJ.SpinHalfHook` (generators `hookE₁ δ`, `hookE₂ δ`)
carries the trace of its endomorphisms. This file computes it on the cleared pieces
`a₀ e₁ + a₁ (δ - e₁)` and `b₀ e₂ + b₁ (δ - e₂)`, and identifies the commutant of the two generators.

* `trace_prod_eq`: the trace of an endomorphism of `R × R` is `(f (1, 0)).1 + (f (0, 1)).2`.
* `trace_piece₁`, `trace_piece₂`: each cleared piece has trace `δ` times the sum of its weights.
* `trace_piece_mul_eq_gluedTrace`: the trace of the product of the two pieces is the glued trace
  `a₀ (b₀ + [3] b₁) + a₁ ([3] b₀ + b₁)`, `[3] = δ² - 1`.
* `mixed_cable_defect_trace`: `2 Tr(A B) - Tr A · Tr B = -(δ² - 2)(a₀ - a₁)(b₀ - b₁)`.
* `hook_commutant_scalar`: an endomorphism commuting with both generators is a scalar.
* `commuting_piece_no_defect`: such an endomorphism has no defect against any endomorphism.

Any commutative ring, no hypothesis on `δ`, no matrices.

These statements were stated in the root-`N18` file
`QOU.StandardModel.N18MixedCableRecouplingDefect` (section `Bridge`) and were moved here unchanged
(same declaration names) because they are statements about the hook module alone; that file
ties them to its cleared coefficient forms (`glued_trace_eq`, `mixed_cable_defect`).

-- Ref: [kauffman-lins1994] L. Kauffman, S. Lins, Temperley–Lieb recoupling theory and invariants of
--      3-manifolds, Ch. 7.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumSixJ

variable {R : Type*} [CommRing R]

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
pieces, as endomorphisms of the hook module, is the glued trace
`a₀ (b₀ + [3] b₁) + a₁ ([3] b₀ + b₁)` with `[3] = δ² - 1`. -/
theorem trace_piece_mul_eq_gluedTrace (δ a₀ a₁ b₀ b₁ : R) :
    LinearMap.trace R (R × R) (piece₁ δ a₀ a₁ * piece₂ δ b₀ b₁) =
      a₀ * (b₀ + (δ ^ 2 - 1) * b₁) + a₁ * ((δ ^ 2 - 1) * b₀ + b₁) := by
  rw [trace_prod_eq]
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
  rw [h1, trace_piece_mul_eq_gluedTrace, trace_piece₁, trace_piece₂]
  ring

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

end MathlibExt.QuantumSixJ
