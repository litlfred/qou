import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormZero

/-!
# The Knizhnik–Zamolodchikov connection is flat

Let `A` be a normed `ℂ`-algebra, `ρ : Sₙ → A` a representation of the symmetric group,
and `κ, c ∈ ℂ`.  On the configuration space of `n` distinct points of `ℂ`,
`confSet n = {z : Fin n → ℂ | z injective}` (an open subset of `ℂⁿ`), the
*KZ connection form* is

  `ω_κ(z)(u) = κ · Σ_{a,b} (u_a - u_b)/(z_a - z_b) · (ρ(s_ab) - c)`,

where `s_ab` is the transposition of `a` and `b` (the diagonal terms vanish).  We regard
`ω_κ(z)` as a real-linear map of the tangent vector `u ∈ ℂⁿ`, so that it fits the real
framework of flat transport in `FlatTransport.lean`.

We prove:

* `kzForm_isFlatOn`: `ω_κ` is continuously differentiable on `confSet n`, with explicit
  derivative `kzForm'`, and its curvature vanishes: `∂_δ ω(u) - ∂_u ω(δ) = [ω(δ), ω(u)]`.
  The derivative is symmetric in `(δ, u)`, so the left side is zero; the right side is zero
  because the components `ω(u)`, `ω(v)` commute (`kzOp_commute`, the Arnold relation).
* `kzForm_equivariant`: `ρ(π) ω(z∘π)(u∘π) = ω(z)(u) ρ(π)` for every permutation `π`.
* `IsTransport.comp_perm`: consequently, if `U` is the transport along a path `γ`, then
  `ρ(π)⁻¹ U ρ(π)` is the transport along the permuted path `γ ∘ π`.

The forms are bundled as continuous `ℝ`-linear maps because the derivative API needs them. Their
algebra lives in `QOU.Core.ArnoldFormLinear` (over a commutative ring, as linear maps). The one
bridge is `coe_arnoldSum` (module `MassTheory.KZHolonomy.ArnoldSumBridge`): the underlying
linear map of the bundled sum `Σ c_ab • (pairDiff a b).smulRight M_ab` is
`ArnoldFormLinear.form c M`. `kzForm_apply`, `kzForm'_apply` (and `nbodyForm_apply`, `nbodyForm_eq_kzForm`, `colourFlavourForm_eq_nbodyForm`
downstream) are that bridge followed by Core lemmas; `smulRight_smul_eq` is
`ArnoldFormLinear.smul_decomp` at `w = re w + im w · i`.

The earlier steps of this file are a chain of modules under `KZForm/`, one
archimedean step each (issue #12834).

Archimedean step: T1 IsTransport.comp_perm
-/

open Equiv Finset
namespace KZHolonomy
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

lemma kzOp_equivariant (ρ : Equiv.Perm (Fin n) →* A) (c : ℂ) (π : Equiv.Perm (Fin n))
    (z u : Fin n → ℂ) :
    ρ π * kzOp ρ c (z ∘ π) (u ∘ π) = kzOp ρ c z u * ρ π := by
  have hsw : ∀ a b, ρ π * ρ (Equiv.swap a b) = ρ (Equiv.swap (π a) (π b)) * ρ π := by
    intro a b
    rw [Equiv.swap_apply_apply, ← map_mul, ← map_mul]
    congr 1
    group
  simp only [kzOp, Finset.mul_sum, Finset.sum_mul]
  conv_rhs => rw [← Equiv.sum_comp π]
  refine Finset.sum_congr rfl fun a _ => ?_
  conv_rhs => rw [← Equiv.sum_comp π]
  refine Finset.sum_congr rfl fun b _ => ?_
  have hd : dlogPair (z ∘ π) (u ∘ π) a b = dlogPair z u (π a) (π b) := rfl
  rw [hd, mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, hsw,
    (Algebra.commutes c (ρ π)).symm]

theorem kzForm_equivariant (ρ : Equiv.Perm (Fin n) →* A) (κ c : ℂ) (π : Equiv.Perm (Fin n))
    (z u : Fin n → ℂ) :
    ρ π * kzForm ρ κ c (z ∘ π) (u ∘ π) = kzForm ρ κ c z u * ρ π := by
  rw [kzForm_apply, kzForm_apply, mul_smul_comm, smul_mul_assoc, kzOp_equivariant]

lemma kzForm_comp_perm (ρ : Equiv.Perm (Fin n) →* A) (κ c : ℂ) (π : Equiv.Perm (Fin n))
    (z u : Fin n → ℂ) :
    kzForm ρ κ c (z ∘ π) (u ∘ π) = ρ π⁻¹ * kzForm ρ κ c z u * ρ π := by
  have h1 : ρ π⁻¹ * ρ π = 1 := by rw [← map_mul, inv_mul_cancel, map_one]
  rw [mul_assoc, ← kzForm_equivariant, ← mul_assoc, h1, one_mul]

theorem IsTransport.comp_perm {ρ : Equiv.Perm (Fin n) →* A} {κ c : ℂ}
    (π : Equiv.Perm (Fin n)) {γ γ' : ℝ → Fin n → ℂ} {U : ℝ → A}
    (hU : IsTransport (kzForm ρ κ c) γ γ' U) :
    IsTransport (kzForm ρ κ c) (fun t => γ t ∘ π) (fun t => γ' t ∘ π)
      (fun t => ρ π⁻¹ * U t * ρ π) := by
  have h1 : ρ π⁻¹ * ρ π = 1 := by rw [← map_mul, inv_mul_cancel, map_one]
  have h2 : ρ π * ρ π⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
  refine ⟨?_, fun t ht => ?_⟩
  · simp only [hU.1, mul_one, h1]
  · refine (((hU.2 t ht).const_mul (ρ π⁻¹)).mul_const (ρ π)).congr_deriv ?_
    show ρ π⁻¹ * (kzForm ρ κ c (γ t) (γ' t) * U t) * ρ π =
      kzForm ρ κ c (γ t ∘ π) (γ' t ∘ π) * (ρ π⁻¹ * U t * ρ π)
    rw [kzForm_comp_perm]
    symm
    calc ρ π⁻¹ * kzForm ρ κ c (γ t) (γ' t) * ρ π * (ρ π⁻¹ * U t * ρ π)
        = ρ π⁻¹ * kzForm ρ κ c (γ t) (γ' t) * (ρ π * ρ π⁻¹) * U t * ρ π := by
          simp only [mul_assoc]
      _ = ρ π⁻¹ * (kzForm ρ κ c (γ t) (γ' t) * U t) * ρ π := by
          rw [h2, mul_one]; simp only [mul_assoc]

end KZHolonomy
