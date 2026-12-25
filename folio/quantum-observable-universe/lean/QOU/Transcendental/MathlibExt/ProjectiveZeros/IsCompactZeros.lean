/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.ProjectiveZeros.ContinuousOnProj

set_option autoImplicit false

/-!
# Topology of the zeros of homogeneous polynomials: `isCompact_zeros`

Archimedean step: T3 `isCompact_zeros`
-/

open MvPolynomial Topology

namespace ProjectiveZeros

variable {n : ℕ}

theorem isCompact_zeros {I : Set (MvPolynomial (Fin n) ℂ)} (hI : ∀ p ∈ I, ∃ d, p.IsHomogeneous d) : IsCompact (zeros I) := by
  have h1 : IsCompact (Metric.sphere (0 : Fin n → ℂ) 1 ∩ ⋂ p ∈ I, {u | eval u p = 0}) :=
    (isCompact_sphere _ _).inter_right (isClosed_biInter fun p _ => isClosed_eq (MvPolynomial.continuous_eval p) continuous_const)
  have h0 : ∀ u ∈ Metric.sphere (0 : Fin n → ℂ) 1, u ≠ 0 := fun u hu => ne_zero_of_mem_unit_sphere ⟨u, hu⟩
  convert h1.image_of_continuousOn (continuousOn_proj.mono fun u hu => h0 u hu.1) using 1
  ext P
  constructor
  · rintro ⟨u, hu, hz, rfl⟩
    have hc : ((‖u‖⁻¹ : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (inv_ne_zero (norm_ne_zero_iff.2 hu))
    refine ⟨((‖u‖⁻¹ : ℝ) : ℂ) • u, ⟨?_, Set.mem_iInter₂.2 (isZero_smul hI hz _)⟩, proj_smul hc u⟩
    rw [mem_sphere_zero_iff_norm, norm_smul, Complex.norm_real, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.2 hu)]
  · rintro ⟨u, ⟨hu, hz⟩, rfl⟩
    exact ⟨u, h0 u hu, fun p hp => Set.mem_iInter₂.1 hz p hp, rfl⟩

end ProjectiveZeros
