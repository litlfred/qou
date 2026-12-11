/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Arnold-class connection forms as linear maps over a commutative ring

Let `S` be a commutative ring, `K` a commutative `S`-algebra and `A` a `K`-module (with the
`S`-action through `K`). Tangent vectors are `u : Fin n → K`. For a coefficient matrix
`c : Fin n → Fin n → K` and residues `M : Fin n → Fin n → A` the *Arnold-class form*

  `form c M (u) = Σ_{a,b} c_ab · (u_a - u_b) · M_ab`

is an `S`-linear map `(Fin n → K) →ₗ[S] A`. It is a sum of `pairDiff a b = (u ↦ u_a - u_b)` against residues via
`LinearMap.smulRight`. No inverse is needed: the coefficient `c_ab` is arbitrary (in the KZ
case it is `κ (z_a - z_b)⁻¹`, supplied by the caller).

Proved here, purely algebraically (`simp`, `ring`, `linear_combination`):

* `form_apply`: the evaluation formula above. (The derivative `kzForm'` of the KZ form,
  evaluated at `δ`, is the form with coefficients `c_ab (δ_a - δ_b)`, so it needs no separate
  bilinear definition.)
* `form_congr`: two forms agree when their terms `c_ab • M_ab` agree.
* `pairResid_rescale`: in a `K`-algebra, `(h w) • (α + β P) = (β h w) • (P - (-(α β')))` when
  `β β' = 1`. This is how the P3 residue `α + β·ρ(s_ab)` with weight `½` becomes the KZ residue
  `ρ(s_ab) - c` with coupling `κ = β/2` and shift `c = -α/β`.
* `comp_form_add`: `φ ∘ form c M + ψ ∘ form c N = form c (φ M + ψ N)` for `K`-compatible
  `S`-linear `φ`, `ψ` (the colour ⊗ flavour split).
* `smul_decomp`: if `w = a + b·i` with `a, b ∈ S`, then `(w p) • x = a • (p • x) + b • ((i p) • x)`
  (real/imaginary decomposition of a complex scalar, with `i` arbitrary).

Extracted from `QOU.Transcendental.MathlibExt.KZHolonomy.KZForm` (`kzForm`, `kzForm'`,
`smulRight_smul_eq`), `QOU.Transcendental.MassTheory.BridgeAStokesNBody` (`nbodyForm`) and
`QOU.Transcendental.MassTheory.BridgeAColourSplit` (`colourFlavourForm`), where `S = ℝ`,
`K = ℂ` and the forms are bundled as continuous linear maps for the derivative API. The one
bridge, `KZHolonomy.coe_arnoldSum` (module
`QOU.Transcendental.MassTheory.KZHolonomy.ArnoldSumBridge`), identifies the underlying linear map of the bundled sum `Σ c_ab • P_ab.smulRight M_ab` (with
`P_ab = u ↦ u_a - u_b`) with `form c M`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.ArnoldFormLinear

open Finset

variable {S K : Type*} [CommRing S] [CommRing K] [Algebra S K] {n : ℕ}

/-- The `S`-linear form `u ↦ u_a - u_b` on `Fin n → K`. -/
def pairDiff (a b : Fin n) : (Fin n → K) →ₗ[S] K :=
  LinearMap.proj (R := S) (φ := fun _ : Fin n => K) a -
    LinearMap.proj (R := S) (φ := fun _ : Fin n => K) b

@[simp] lemma pairDiff_apply (a b : Fin n) (u : Fin n → K) :
    pairDiff (S := S) a b u = u a - u b := rfl

variable {A : Type*} [AddCommGroup A] [Module K A] [Module S A] [IsScalarTower S K A]

/-- The Arnold-class form `u ↦ Σ_{a,b} c_ab (u_a - u_b) M_ab`. -/
def form (c : Fin n → Fin n → K) (M : Fin n → Fin n → A) : (Fin n → K) →ₗ[S] A :=
  ∑ a, ∑ b, c a b • (pairDiff (S := S) a b).smulRight (M a b)

theorem form_apply (c : Fin n → Fin n → K) (M : Fin n → Fin n → A) (u : Fin n → K) :
    form (S := S) c M u = ∑ a, ∑ b, (c a b * (u a - u b)) • M a b := by
  simp [form, LinearMap.sum_apply, LinearMap.smulRight_apply, mul_smul]

/-- Two forms agree when their terms `c_ab • M_ab` agree. -/
theorem form_congr {c c' : Fin n → Fin n → K} {M M' : Fin n → Fin n → A}
    (h : ∀ a b, c a b • M a b = c' a b • M' a b) : form (S := S) c M = form (S := S) c' M' := by
  refine LinearMap.ext fun u => ?_
  rw [form_apply, form_apply]
  refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => ?_
  rw [mul_comm (c a b), mul_comm (c' a b), mul_smul, mul_smul, h]

/-- The P3 residue `α + β P` with weight `h w` is the KZ residue `P - c` with weight
`β h w` and shift `c = -(α β')`, where `β β' = 1`. -/
theorem pairResid_rescale {B : Type*} [Ring B] [Algebra K B] {α β β' h w : K}
    (hβ : β * β' = 1) (P : B) :
    (h * w) • (algebraMap K B α + β • P) =
      (β * h * w) • (P - algebraMap K B (-(α * β'))) := by
  simp only [Algebra.algebraMap_eq_smul_one, smul_add, smul_smul, neg_smul, sub_neg_eq_add]
  have : β * h * w * (α * β') = h * w * α := by linear_combination (h * w * α) * hβ
  rw [this, add_comm]
  congr 1
  rw [mul_comm (h * w) β, mul_assoc]

/-- Pushing two forms with the same coefficients forward along `K`-compatible maps and adding
them gives the form of the pushed residues. -/
theorem comp_form_add {B C : Type*} [AddCommGroup B] [Module K B] [Module S B]
    [IsScalarTower S K B] [AddCommGroup C] [Module K C] [Module S C] [IsScalarTower S K C]
    (φ : A →ₗ[S] C) (ψ : B →ₗ[S] C) (hφ : ∀ (k : K) x, φ (k • x) = k • φ x)
    (hψ : ∀ (k : K) x, ψ (k • x) = k • ψ x)
    (c : Fin n → Fin n → K) (M : Fin n → Fin n → A) (N : Fin n → Fin n → B) :
    φ ∘ₗ form (S := S) c M + ψ ∘ₗ form (S := S) c N =
      form (S := S) c (fun a b => φ (M a b) + ψ (N a b)) := by
  refine LinearMap.ext fun u => ?_
  simp only [LinearMap.add_apply, LinearMap.comp_apply, form_apply, map_sum, hφ, hψ, smul_add,
    sum_add_distrib]

/-- Real/imaginary decomposition of a scalar: if `w = a + b i` with `a, b ∈ S`, then
`(w p) • x = a • (p • x) + b • ((i p) • x)`. -/
theorem smul_decomp {N : Type*} [AddCommGroup N] [Module K N] [Module S N] [IsScalarTower S K N]
    {w i : K} {a b : S} (hw : w = algebraMap S K a + algebraMap S K b * i) (p : K) (x : N) :
    (w * p) • x = a • (p • x) + b • ((i * p) • x) := by
  rw [← algebraMap_smul K a (p • x), ← algebraMap_smul K b ((i * p) • x), smul_smul, smul_smul,
    ← add_smul, hw]
  congr 1
  ring

end QOU.Core.ArnoldFormLinear
